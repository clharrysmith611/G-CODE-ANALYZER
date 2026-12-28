# Contributing to G-CODE Analyzer

Thanks for your interest in improving G-CODE Analyzer! Bug reports, feature requests, documentation fixes and pull requests are all welcome.

## Reporting bugs

Please [open an issue](https://github.com/clharrysmith611/G-CODE-ANALYZER/issues/new/choose) using the **Bug report** template and include:

- The app version (see the release you downloaded) and your Windows version.
- Steps to reproduce.
- **A small G-code sample that shows the problem.** This is the single most helpful thing you can attach. Please remove anything proprietary first.
- Screenshots, if the problem is visual.

## Suggesting features

Use the **Feature request** template. Describe the workflow you are trying to accomplish, not just the button you'd like. That helps us find the best solution.

## Development setup

1. Install the [.NET 10 SDK](https://dotnet.microsoft.com/download/dotnet/10.0) and (optionally) Visual Studio 2026 with the *.NET desktop development* workload.
2. Fork and clone the repository.
3. Build and run:

   ```powershell
   dotnet build GcodeAnalyzer/GcodeAnalyzer.csproj -c Release
   dotnet run --project GcodeAnalyzer/GcodeAnalyzer.csproj
   ```

## Pull request guidelines

- Create a feature branch from `main`.
- Keep changes focused; one feature or fix per pull request.
- The build must succeed **with zero warnings** (CI uses `-warnaserror`).
- Follow the existing style: file-scoped namespaces where already used, nullable reference types enabled, XML doc comments on public members.
- **Save source files as UTF-8.** In XAML, prefer numeric character references (for example `&#x1F4BE;`) for emoji and symbols; in C# use `\u`/`\U` escapes. This prevents glyphs from being corrupted to `?`.
- Test with a few real-world G-code files (different CAM post-processors if possible) and confirm that the 2D view, 3D view, simulator and statistics still behave correctly.
- Update `README.md` and `CHANGELOG.md` (under an *Unreleased* heading) when behavior changes.

## Releasing (maintainers)

1. Update `<Version>`, `<AssemblyVersion>` and `<FileVersion>` in `GcodeAnalyzer/GcodeAnalyzer.csproj`, and move the changelog entries under the new version.
2. Commit, then tag and push:

   ```powershell
   git tag -a v1.2.0 -m "G-CODE Analyzer v1.2.0"
   git push origin main v1.2.0
   ```

3. The **Release** workflow builds the ZIPs and publishes the GitHub Release automatically.

## License

By contributing, you agree that your contributions will be licensed under the [MIT License](LICENSE).
