export module dep;

export struct Dep
{
    int n;
    operator int() const { return n; }
};

export Dep fromDep()
{
    return {42};
}
