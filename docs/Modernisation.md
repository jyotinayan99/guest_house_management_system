# Archive plan and handover

1. **Preserve the baseline.** Keep the original download separately. Exclude generated files, personal photos, Access data and mail credentials from the new distribution. Review the original Git history separately before publication. Rotate any previously exposed live credentials.
2. **Rebuild the project structure.** Target VS 2022 v143 in Win32 for compatibility with the old provider. Start in desktop/Program.cpp. Group 49 forms and controls by feature with adjacent resources. Keep the two conflicting room drafts in archive/variants outside compilation. SourceMap.md and Handlers.csv record the renames.
3. **Reduce coupling in the old client.** Centralise database location and string conversion. Associate staff buttons with employee IDs and keep search results per view. Retain the original designer controls, role screens and most form logic. The selected staff ID remains shared between screens.
4. **Make booking rules independently testable.** The native application owns its room list and bookings. A booking captures the room rate, party size, guest and interval. The service validates requests, checks conflicts on approval, enforces occupancy and housekeeping, and calculates invoices in whole rupees. The CLI handles input and output. This is a separate reconstruction with sample rates. It does not update Access or drive the old forms.
5. **Verify before archiving.** Native tests and the sample invoice ran under GCC. The MSBuild project and resource XML received static checks only. Complete the Windows checks below before claiming a working desktop build.

## Windows checklist

- [ ] Extract into a fresh folder. Build with Ctrl+Shift+B and replay the README example.
- [ ] Submit two overlapping requests and approve both. Expect the second approval to fail. Cancel the pending request.
- [ ] Build the desktop target. Launch without a database and verify the missing-file message.
- [ ] If a disposable compatible database exists, verify welcome images, role navigation, registration, booking approval, checkout and staff selection after scrolling. Check the affected rows after reopening. Keep the database outside Git.
- [ ] Review the diff on a local branch. Retain the existing repository history and remove obsolete tracked files from the working tree when replacing the project. Copying over the old tree alone leaves stale files.

Stop after the demo passes and any remaining desktop limitations are documented. Persistence redesign and a new authentication system are outside this archive.
