{
  description = "My derivations, templates and the world";

  outputs = { self }: {
    #packages = import ./packages;
    templates = import ./templates;
  };
}
