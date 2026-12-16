With(
    {
        Issue: If(
            IsBlank(TrimEnds(QuoteTitle)), "Enter a request title.",
            IsBlank(SelectedProjectId), "Select a project.",
            IsBlank(SelectedSiteId), "Select a site.",
            !FormIsValid, "Complete the other required fields.",
            Blank()
        )
    },
    {
        CanSubmit: IsBlank(Issue),
        Message: Coalesce(Issue, "Ready to submit.")
    }
)