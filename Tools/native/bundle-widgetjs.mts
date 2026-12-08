// SPDX-License-Identifier: GPL-3.0-or-later
// Bundle only JS from pinned TypeScript. Bytecode is compiled separately by the
// source-bootstrapped compiler, never by the upstream cached qjsc binary.
import path from 'node:path';
import fs from 'node:fs/promises';
import { createRequire } from 'node:module';
import { pathToFileURL } from 'node:url';

const [root, output] = process.argv.slice(2);
if (!root || !output) throw new Error('Expected widget source root and output directory');
const require = createRequire(path.join(root, 'packages/core/package.json'));
const { build } = require('esbuild');
const scripts = path.join(root, 'packages/core/scripts');
const options = await import(pathToFileURL(path.join(scripts, 'sandbox-build.ts')).href);
const version = await import(pathToFileURL(path.join(scripts, 'version.ts')).href);
const current = version.readVersion();
version.assertVersionsAgree(current);
const stamp = version.bundleStamp(current);
const source = path.join(root, 'packages/core');
await fs.mkdir(output, { recursive: true });
for (const [name, config] of [
    ['sandbox', options.sandboxBuildOptions(source)],
    ['renderer', options.rendererBuildOptions(source, 'android')],
    ['validator', options.validatorBuildOptions(source)],
]) {
    const result = await build({ ...config, banner: { js: stamp } });
    await fs.writeFile(path.join(output, `${name}-bundle.js`), result.outputFiles[0].text);
}
