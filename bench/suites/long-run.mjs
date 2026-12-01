import { sampleProcessTree } from "../common/process-tree.mjs";

// Reuses one browser session for many navigations to catch retained arenas,
// stale scheduler tasks and lifecycle leaks that idle snapshots cannot see.
export async function runLongRunSuite(context, factories) {
  const suite = "long-run";
  const url = context.fixtures.dynamic;
  if (!url) throw new Error("long-run suite requires the deterministic dynamic fixture");
  process.stdout.write(`\n${suite}\n`);

  for (const factory of context.ordered(factories, suite)) {
    const runtime = factory.create();
    let session = null;
    const startedAt = new Date().toISOString();
    try {
      await runtime.launch();
      const before = await sampleProcessTree(runtime.pid, context.options.memorySampling);
      session = await runtime.newSession();
      const total = context.options.longRunWarmup + context.options.longRunIterations;
      // Measure after session creation and warmup, not just before allocation.
      // Sample a bounded number of checkpoints outside navigation timings.
      const sampleEvery = Math.max(1, Math.ceil(context.options.longRunIterations / 10));
      let steadyBaseline = null;
      let peakSteadyRss = 0;
      let measuredSuccesses = 0;
      for (let index = 0; index < total; index += 1) {
        const warmup = index < context.options.longRunWarmup;
        const iteration = warmup ? index + 1 : index - context.options.longRunWarmup + 1;
        if (index === context.options.longRunWarmup) {
          steadyBaseline = await sampleProcessTree(runtime.pid, context.options.memorySampling);
          peakSteadyRss = steadyBaseline.rssBytes;
        }
        const iterationStarted = performance.now();
        try {
          const navigation = await session.navigate(
            `${url}?longRun=${index}`,
            { waitUntil: "domcontentloaded", timeoutMs: context.options.timeoutMs },
          );
          const checksum = await session.evaluate("document.querySelector('#fixture')?.getAttribute('data-checksum')");
          if (!checksum || checksum === "pending") throw new Error(`Fixture validation failed: ${checksum}`);
          if (!warmup) measuredSuccesses += 1;
          await context.record({
            suite,
            workload: "reused-session-navigation",
            baseline: factory.id,
            iteration,
            warmup,
            startedAt,
            metrics: {
              durationMs: performance.now() - iterationStarted,
              navigationMs: navigation.durationMs,
              navigationAckMs: navigation.navigationAckMs,
              sessionCount: 1,
            },
          });
        } catch (error) {
          await context.record({ suite, workload: "reused-session-navigation", baseline: factory.id, iteration, warmup, startedAt, error });
        }
        if (!warmup && (iteration % sampleEvery === 0 || index + 1 === total)) {
          try {
            const sample = await sampleProcessTree(runtime.pid, context.options.memorySampling);
            peakSteadyRss = Math.max(peakSteadyRss, sample.peakRssBytes, sample.rssBytes);
            await context.record({suite,workload:"reused-session-memory-checkpoint",baseline:factory.id,iteration,warmup:false,startedAt,
              metrics:{durationMs:0,navigationCount:iteration,successfulNavigations:measuredSuccesses,rssBytes:sample.rssBytes,virtualMemoryBytes:sample.virtualMemoryBytes,
                rssDeltaBytes:sample.rssBytes-steadyBaseline.rssBytes,threadCount:sample.threadCount,processCount:sample.processCount}});
          } catch(error) {
            await context.record({suite,workload:"reused-session-memory-checkpoint",baseline:factory.id,iteration,warmup:false,startedAt,error});
          }
        }
      }
      const after = await sampleProcessTree(runtime.pid, context.options.memorySampling);
      await context.record({
        suite,
        workload: "reused-session-stability",
        baseline: factory.id,
        iteration: 1,
        warmup: false,
        startedAt,
        metrics: {
          durationMs: 0,
          navigationCount: total,
          baselineRssBytes: before.rssBytes,
          rssBytes: after.rssBytes,
          peakRssBytes: after.peakRssBytes,
          rssDeltaBytes: after.rssBytes - before.rssBytes,
          successfulNavigations: measuredSuccesses,
          ...(steadyBaseline ? {steadyBaselineRssBytes:steadyBaseline.rssBytes,steadyRssDeltaBytes:after.rssBytes-steadyBaseline.rssBytes,steadyPeakRssBytes:Math.max(peakSteadyRss,after.rssBytes)} : {}),
          baselineVirtualMemoryBytes: before.virtualMemoryBytes,
          virtualMemoryBytes: after.virtualMemoryBytes,
          peakVirtualMemoryBytes: after.peakVirtualMemoryBytes,
          virtualMemoryDeltaBytes: after.virtualMemoryBytes - before.virtualMemoryBytes,
          averageCpuPercent: after.averageCpuPercent,
          processCount: after.processCount,
          threadCount: after.threadCount,
        },
      });
    } catch (error) {
      await context.record({ suite, workload: "reused-session-stability", baseline: factory.id, iteration: 1, warmup: false, startedAt, error });
    } finally {
      await session?.close().catch(() => {});
      await runtime.close().catch(() => {});
    }
  }
}
