#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Google_Gmail
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("GoogleGmailContracts.API.Users.Drafts.Upload.MultipartUserIdRequest.route", expected: 3) {
                Benchmark.consume(GoogleGmailContracts.API.Users.Drafts.Upload.MultipartUserIdRequest.route)
            }
            Self.record("GoogleGmailContracts.API.Users.Drafts.Upload.MultipartUserIdId.route", expected: 3) {
                Benchmark.consume(GoogleGmailContracts.API.Users.Drafts.Upload.MultipartUserIdId.route)
            }
            Self.record("GoogleGmailContracts.API.Users.Drafts.Upload.Create.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Drafts.Upload.Create.route) }
            Self.record("GoogleGmailContracts.API.Users.Drafts.Upload.Replace.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Drafts.Upload.Replace.route) }
            Self.record("GoogleGmailContracts.API.Users.Drafts.Send.Upload.Multipart.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Drafts.Send.Upload.Multipart.route) }
            Self.record("GoogleGmailContracts.API.Users.Drafts.Send.Upload.Create.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Drafts.Send.Upload.Create.route) }
            Self.record("GoogleGmailContracts.API.Users.Drafts.Send.Resumable.Create.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Drafts.Send.Resumable.Create.route) }
            Self.record("GoogleGmailContracts.API.Users.Drafts.Send.Create.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Drafts.Send.Create.route) }
            Self.record("GoogleGmailContracts.API.Users.Drafts.Resumable.Create.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Drafts.Resumable.Create.route) }
            Self.record("GoogleGmailContracts.API.Users.Drafts.Resumable.Replace.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Drafts.Resumable.Replace.route) }
            Self.record("GoogleGmailContracts.API.Users.Drafts.List.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Drafts.List.route) }
            Self.record("GoogleGmailContracts.API.Users.Drafts.Create.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Drafts.Create.route) }
            Self.record("GoogleGmailContracts.API.Users.Drafts.Get.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Drafts.Get.route) }
            Self.record("GoogleGmailContracts.API.Users.Drafts.Replace.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Drafts.Replace.route) }
            Self.record("GoogleGmailContracts.API.Users.Drafts.Delete.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Drafts.Delete.route) }
            Self.record("GoogleGmailContracts.API.Users.Messages.Import.Upload.Multipart.route", expected: 3) {
                Benchmark.consume(GoogleGmailContracts.API.Users.Messages.Import.Upload.Multipart.route)
            }
            Self.record("GoogleGmailContracts.API.Users.Messages.Import.Upload.Create.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Messages.Import.Upload.Create.route) }
            Self.record("GoogleGmailContracts.API.Users.Messages.Import.Resumable.Create.route", expected: 3) {
                Benchmark.consume(GoogleGmailContracts.API.Users.Messages.Import.Resumable.Create.route)
            }
            Self.record("GoogleGmailContracts.API.Users.Messages.Import.Create.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Messages.Import.Create.route) }
            Self.record("GoogleGmailContracts.API.Users.Messages.Upload.Multipart.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Messages.Upload.Multipart.route) }
            Self.record("GoogleGmailContracts.API.Users.Messages.Upload.Create.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Messages.Upload.Create.route) }
            Self.record("GoogleGmailContracts.API.Users.Messages.Send.Upload.Multipart.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Messages.Send.Upload.Multipart.route) }
            Self.record("GoogleGmailContracts.API.Users.Messages.Send.Upload.Create.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Messages.Send.Upload.Create.route) }
            Self.record("GoogleGmailContracts.API.Users.Messages.Send.Resumable.Create.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Messages.Send.Resumable.Create.route) }
            Self.record("GoogleGmailContracts.API.Users.Messages.Send.Create.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Messages.Send.Create.route) }
            Self.record("GoogleGmailContracts.API.Users.Messages.BatchDelete.Create.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Messages.BatchDelete.Create.route) }
            Self.record("GoogleGmailContracts.API.Users.Messages.BatchModify.Create.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Messages.BatchModify.Create.route) }
            Self.record("GoogleGmailContracts.API.Users.Messages.Resumable.Create.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Messages.Resumable.Create.route) }
            Self.record("GoogleGmailContracts.API.Users.Messages.Attachments.Get.route", expected: 4) { Benchmark.consume(GoogleGmailContracts.API.Users.Messages.Attachments.Get.route) }
            Self.record("GoogleGmailContracts.API.Users.Messages.Get.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Messages.Get.route) }
            Self.record("GoogleGmailContracts.API.Users.Messages.Delete.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Messages.Delete.route) }
            Self.record("GoogleGmailContracts.API.Users.Messages.List.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Messages.List.route) }
            Self.record("GoogleGmailContracts.API.Users.Messages.Create.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Messages.Create.route) }
            Self.record("GoogleGmailContracts.API.Users.Messages.Modify.route", expected: 4) { Benchmark.consume(GoogleGmailContracts.API.Users.Messages.Modify.route) }
            Self.record("GoogleGmailContracts.API.Users.Messages.Trash.route", expected: 4) { Benchmark.consume(GoogleGmailContracts.API.Users.Messages.Trash.route) }
            Self.record("GoogleGmailContracts.API.Users.Messages.Untrash.route", expected: 4) { Benchmark.consume(GoogleGmailContracts.API.Users.Messages.Untrash.route) }
            Self.record("GoogleGmailContracts.API.Users.Profile.Get.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Profile.Get.route) }
            Self.record("GoogleGmailContracts.API.Users.History.List.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.History.List.route) }
            Self.record("GoogleGmailContracts.API.Users.Labels.List.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Labels.List.route) }
            Self.record("GoogleGmailContracts.API.Users.Labels.Create.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Labels.Create.route) }
            Self.record("GoogleGmailContracts.API.Users.Labels.Get.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Labels.Get.route) }
            Self.record("GoogleGmailContracts.API.Users.Labels.Replace.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Labels.Replace.route) }
            Self.record("GoogleGmailContracts.API.Users.Labels.Update.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Labels.Update.route) }
            Self.record("GoogleGmailContracts.API.Users.Labels.Delete.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Labels.Delete.route) }
            Self.record("GoogleGmailContracts.API.Users.Settings.AutoForwarding.Get.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Settings.AutoForwarding.Get.route) }
            Self.record("GoogleGmailContracts.API.Users.Settings.AutoForwarding.Replace.route", expected: 3) {
                Benchmark.consume(GoogleGmailContracts.API.Users.Settings.AutoForwarding.Replace.route)
            }
            Self.record("GoogleGmailContracts.API.Users.Settings.Imap.Get.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Settings.Imap.Get.route) }
            Self.record("GoogleGmailContracts.API.Users.Settings.Imap.Replace.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Settings.Imap.Replace.route) }
            Self.record("GoogleGmailContracts.API.Users.Settings.Language.Get.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Settings.Language.Get.route) }
            Self.record("GoogleGmailContracts.API.Users.Settings.Language.Replace.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Settings.Language.Replace.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("GoogleGmailContracts.API.Users.Settings.Pop.Get.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Settings.Pop.Get.route) }
            Self.record("GoogleGmailContracts.API.Users.Settings.Pop.Replace.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Settings.Pop.Replace.route) }
            Self.record("GoogleGmailContracts.API.Users.Settings.Vacation.Get.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Settings.Vacation.Get.route) }
            Self.record("GoogleGmailContracts.API.Users.Settings.Vacation.Replace.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Settings.Vacation.Replace.route) }
            Self.record("GoogleGmailContracts.API.Users.Settings.Cse.Identities.List.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Settings.Cse.Identities.List.route) }
            Self.record("GoogleGmailContracts.API.Users.Settings.Cse.Identities.Create.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Settings.Cse.Identities.Create.route) }
            Self.record("GoogleGmailContracts.API.Users.Settings.Cse.Identities.Get.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Settings.Cse.Identities.Get.route) }
            Self.record("GoogleGmailContracts.API.Users.Settings.Cse.Identities.Update.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Settings.Cse.Identities.Update.route) }
            Self.record("GoogleGmailContracts.API.Users.Settings.Cse.Identities.Delete.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Settings.Cse.Identities.Delete.route) }
            Self.record("GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.List.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.List.route) }
            Self.record("GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Create.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Create.route) }
            Self.record("GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Disable.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Disable.route) }
            Self.record("GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Enable.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Enable.route) }
            Self.record("GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Get.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Get.route) }
            Self.record("GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Obliterate.route", expected: 3) {
                Benchmark.consume(GoogleGmailContracts.API.Users.Settings.Cse.Keypairs.Obliterate.route)
            }
            Self.record("GoogleGmailContracts.API.Users.Settings.Delegates.List.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Settings.Delegates.List.route) }
            Self.record("GoogleGmailContracts.API.Users.Settings.Delegates.Create.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Settings.Delegates.Create.route) }
            Self.record("GoogleGmailContracts.API.Users.Settings.Delegates.Get.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Settings.Delegates.Get.route) }
            Self.record("GoogleGmailContracts.API.Users.Settings.Delegates.Delete.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Settings.Delegates.Delete.route) }
            Self.record("GoogleGmailContracts.API.Users.Settings.Filters.List.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Settings.Filters.List.route) }
            Self.record("GoogleGmailContracts.API.Users.Settings.Filters.Create.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Settings.Filters.Create.route) }
            Self.record("GoogleGmailContracts.API.Users.Settings.Filters.Get.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Settings.Filters.Get.route) }
            Self.record("GoogleGmailContracts.API.Users.Settings.Filters.Delete.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Settings.Filters.Delete.route) }
            Self.record("GoogleGmailContracts.API.Users.Settings.ForwardingAddresses.List.route", expected: 4) {
                Benchmark.consume(GoogleGmailContracts.API.Users.Settings.ForwardingAddresses.List.route)
            }
            Self.record("GoogleGmailContracts.API.Users.Settings.ForwardingAddresses.Create.route", expected: 4) {
                Benchmark.consume(GoogleGmailContracts.API.Users.Settings.ForwardingAddresses.Create.route)
            }
            Self.record("GoogleGmailContracts.API.Users.Settings.ForwardingAddresses.Get.route", expected: 4) {
                Benchmark.consume(GoogleGmailContracts.API.Users.Settings.ForwardingAddresses.Get.route)
            }
            Self.record("GoogleGmailContracts.API.Users.Settings.ForwardingAddresses.Delete.route", expected: 4) {
                Benchmark.consume(GoogleGmailContracts.API.Users.Settings.ForwardingAddresses.Delete.route)
            }
            Self.record("GoogleGmailContracts.API.Users.Settings.SendAs.SmimeInfo.Get.route", expected: 4) { Benchmark.consume(GoogleGmailContracts.API.Users.Settings.SendAs.SmimeInfo.Get.route) }
            Self.record("GoogleGmailContracts.API.Users.Settings.SendAs.SmimeInfo.Delete.route", expected: 4) {
                Benchmark.consume(GoogleGmailContracts.API.Users.Settings.SendAs.SmimeInfo.Delete.route)
            }
            Self.record("GoogleGmailContracts.API.Users.Settings.SendAs.SmimeInfo.List.route", expected: 4) { Benchmark.consume(GoogleGmailContracts.API.Users.Settings.SendAs.SmimeInfo.List.route) }
            Self.record("GoogleGmailContracts.API.Users.Settings.SendAs.SmimeInfo.Create.route", expected: 4) {
                Benchmark.consume(GoogleGmailContracts.API.Users.Settings.SendAs.SmimeInfo.Create.route)
            }
            Self.record("GoogleGmailContracts.API.Users.Settings.SendAs.SmimeInfo.SetDefault.route", expected: 5) {
                Benchmark.consume(GoogleGmailContracts.API.Users.Settings.SendAs.SmimeInfo.SetDefault.route)
            }
            Self.record("GoogleGmailContracts.API.Users.Settings.SendAs.List.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Settings.SendAs.List.route) }
            Self.record("GoogleGmailContracts.API.Users.Settings.SendAs.Create.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Settings.SendAs.Create.route) }
            Self.record("GoogleGmailContracts.API.Users.Settings.SendAs.Get.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Settings.SendAs.Get.route) }
            Self.record("GoogleGmailContracts.API.Users.Settings.SendAs.Replace.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Settings.SendAs.Replace.route) }
            Self.record("GoogleGmailContracts.API.Users.Settings.SendAs.Update.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Settings.SendAs.Update.route) }
            Self.record("GoogleGmailContracts.API.Users.Settings.SendAs.Delete.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Settings.SendAs.Delete.route) }
            Self.record("GoogleGmailContracts.API.Users.Settings.SendAs.Verify.route", expected: 4) { Benchmark.consume(GoogleGmailContracts.API.Users.Settings.SendAs.Verify.route) }
            Self.record("GoogleGmailContracts.API.Users.Threads.Get.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Threads.Get.route) }
            Self.record("GoogleGmailContracts.API.Users.Threads.Delete.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Threads.Delete.route) }
            Self.record("GoogleGmailContracts.API.Users.Threads.List.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Threads.List.route) }
            Self.record("GoogleGmailContracts.API.Users.Threads.Modify.route", expected: 4) { Benchmark.consume(GoogleGmailContracts.API.Users.Threads.Modify.route) }
            Self.record("GoogleGmailContracts.API.Users.Threads.Trash.route", expected: 4) { Benchmark.consume(GoogleGmailContracts.API.Users.Threads.Trash.route) }
            Self.record("GoogleGmailContracts.API.Users.Threads.Untrash.route", expected: 4) { Benchmark.consume(GoogleGmailContracts.API.Users.Threads.Untrash.route) }
            Self.record("GoogleGmailContracts.API.Users.Stop.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Stop.route) }
            Self.record("GoogleGmailContracts.API.Users.Watch.route", expected: 3) { Benchmark.consume(GoogleGmailContracts.API.Users.Watch.route) }
            Self.record("GoogleGmailContracts.API.Resumable.Users.Drafts.Create.Send.route", expected: 1) { Benchmark.consume(GoogleGmailContracts.API.Resumable.Users.Drafts.Create.Send.route) }
            Self.record("GoogleGmailContracts.API.Resumable.Users.Drafts.Send.Send.route", expected: 1) { Benchmark.consume(GoogleGmailContracts.API.Resumable.Users.Drafts.Send.Send.route) }
            Self.record("GoogleGmailContracts.API.Resumable.Users.Drafts.Update.Send.route", expected: 1) { Benchmark.consume(GoogleGmailContracts.API.Resumable.Users.Drafts.Update.Send.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("GoogleGmailContracts.API.Resumable.Users.Messages.Import.Send.route", expected: 1) { Benchmark.consume(GoogleGmailContracts.API.Resumable.Users.Messages.Import.Send.route) }
            Self.record("GoogleGmailContracts.API.Resumable.Users.Messages.Send.Run.route", expected: 1) { Benchmark.consume(GoogleGmailContracts.API.Resumable.Users.Messages.Send.Run.route) }
            Self.record("GoogleGmailContracts.API.Resumable.Users.Messages.Send.Send.route", expected: 1) { Benchmark.consume(GoogleGmailContracts.API.Resumable.Users.Messages.Send.Send.route) }
        }
    }
#endif
