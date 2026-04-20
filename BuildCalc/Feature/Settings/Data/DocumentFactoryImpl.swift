import Foundation

final class DocumentFactoryImpl: DocumentFactory {
    func create(_ type: DocumentType) -> Document {
        switch type {
        case .privacy:
            return createPrivacyDocument()
        case .terms:
            return createTermsDocument()
        }
    }
    
    private func createPrivacyDocument() -> Document {
        Document(
            id: UUID(),
            title: "Privacy Policy",
            description: """
                Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nunc facilisis, felis id aliquet consectetur, mauris tellus bibendum ante, non pellentesque est justo nec magna. Pellentesque vulputate magna tellus, ac volutpat nulla fringilla at. Sed porttitor vel ligula in tincidunt. Ut at odio tincidunt, pharetra nisi at, congue eros. Etiam vehicula ut risus vel mollis. Nam elementum dolor metus, non consectetur est sodales rutrum. Sed tempor felis sed magna volutpat auctor.

                Aenean venenatis elit et eros dapibus, sit amet luctus urna efficitur. Vivamus lobortis nec quam ac iaculis. Donec egestas nunc sit amet arcu mollis, sit amet tristique urna vulputate. Curabitur eu lectus non sem ornare tempus. Duis tristique, nibh a tincidunt tempor, turpis mi elementum risus, non pulvinar ligula orci nec turpis. Integer posuere nibh eget risus venenatis elementum. Nulla id urna ac turpis imperdiet consectetur. Vivamus at tellus ut orci mollis sagittis. Maecenas eu turpis at ante volutpat facilisis ac ut sem. Proin diam arcu, rhoncus ac massa ac, varius imperdiet erat. Etiam lectus tortor, varius quis sapien ut, vehicula aliquam lectus.

                Quisque pellentesque bibendum quam a mollis. Praesent scelerisque ut dui in pretium. Mauris tristique molestie tortor, vel cursus libero iaculis a. In enim enim, tempor sed justo at, mollis pretium felis. Sed ultricies facilisis arcu, eget elementum sapien posuere eget. Praesent sit amet pellentesque metus. Aenean tempor pellentesque dolor eu semper. Vestibulum et placerat mi.

                Integer vel quam mi. Etiam nisi erat, accumsan pharetra nulla sed, pellentesque tincidunt purus. In sollicitudin sed turpis eu ultricies. Quisque rutrum tincidunt elit non vehicula. Vivamus venenatis condimentum euismod. Vivamus aliquet elementum ligula vel consequat. Sed vitae diam tortor. Quisque aliquet, lectus in lacinia condimentum, nisi metus imperdiet mauris, vel vulputate urna velit at turpis. Aenean semper blandit tellus eu commodo. Vestibulum elit turpis, tristique sit amet laoreet vel, gravida nec sem. Curabitur vehicula, velit et malesuada consectetur, tellus sem varius leo, at aliquam mi tortor vitae diam.

                Quisque ligula risus, vehicula nec pretium in, accumsan nec elit. Quisque vestibulum mollis turpis sit amet imperdiet. Nullam egestas nunc non felis interdum ultricies. Ut eget sagittis massa. Cras sed bibendum ligula. Fusce bibendum, justo eu imperdiet malesuada, est elit molestie lacus, non eleifend ante risus eu urna. Maecenas varius consequat sagittis. Sed eget mauris quis libero pretium tristique quis ac nisl.
                """
        )
    }
    
    private func createTermsDocument() -> Document {
        Document(
            id: UUID(),
            title: "Terms",
            description: """
                Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nunc facilisis, felis id aliquet consectetur, mauris tellus bibendum ante, non pellentesque est justo nec magna. Pellentesque vulputate magna tellus, ac volutpat nulla fringilla at. Sed porttitor vel ligula in tincidunt. Ut at odio tincidunt, pharetra nisi at, congue eros. Etiam vehicula ut risus vel mollis. Nam elementum dolor metus, non consectetur est sodales rutrum. Sed tempor felis sed magna volutpat auctor.

                Aenean venenatis elit et eros dapibus, sit amet luctus urna efficitur. Vivamus lobortis nec quam ac iaculis. Donec egestas nunc sit amet arcu mollis, sit amet tristique urna vulputate. Curabitur eu lectus non sem ornare tempus. Duis tristique, nibh a tincidunt tempor, turpis mi elementum risus, non pulvinar ligula orci nec turpis. Integer posuere nibh eget risus venenatis elementum. Nulla id urna ac turpis imperdiet consectetur. Vivamus at tellus ut orci mollis sagittis. Maecenas eu turpis at ante volutpat facilisis ac ut sem. Proin diam arcu, rhoncus ac massa ac, varius imperdiet erat. Etiam lectus tortor, varius quis sapien ut, vehicula aliquam lectus.

                Quisque pellentesque bibendum quam a mollis. Praesent scelerisque ut dui in pretium. Mauris tristique molestie tortor, vel cursus libero iaculis a. In enim enim, tempor sed justo at, mollis pretium felis. Sed ultricies facilisis arcu, eget elementum sapien posuere eget. Praesent sit amet pellentesque metus. Aenean tempor pellentesque dolor eu semper. Vestibulum et placerat mi.

                Integer vel quam mi. Etiam nisi erat, accumsan pharetra nulla sed, pellentesque tincidunt purus. In sollicitudin sed turpis eu ultricies. Quisque rutrum tincidunt elit non vehicula. Vivamus venenatis condimentum euismod. Vivamus aliquet elementum ligula vel consequat. Sed vitae diam tortor. Quisque aliquet, lectus in lacinia condimentum, nisi metus imperdiet mauris, vel vulputate urna velit at turpis. Aenean semper blandit tellus eu commodo. Vestibulum elit turpis, tristique sit amet laoreet vel, gravida nec sem. Curabitur vehicula, velit et malesuada consectetur, tellus sem varius leo, at aliquam mi tortor vitae diam.

                Quisque ligula risus, vehicula nec pretium in, accumsan nec elit. Quisque vestibulum mollis turpis sit amet imperdiet. Nullam egestas nunc non felis interdum ultricies. Ut eget sagittis massa. Cras sed bibendum ligula. Fusce bibendum, justo eu imperdiet malesuada, est elit molestie lacus, non eleifend ante risus eu urna. Maecenas varius consequat sagittis. Sed eget mauris quis libero pretium tristique quis ac nisl.
                """
            )
    }
}
