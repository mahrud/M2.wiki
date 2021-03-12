newPackage(
  "TestError",
  PackageImports=>{"Dummy1","Dummy2"}
  )

TEST ///
  needsPackage "TestError";
///

end
