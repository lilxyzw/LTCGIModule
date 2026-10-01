#ifdef UNITY_PASS_FORWARDBASE
{
    jp_lilxyzw_ltcgimodule_struct acc = (jp_lilxyzw_ltcgimodule_struct)0;
    LTCGI_Contribution(acc, vertex.position, sd.N_detail, vertex.V, sd.roughness, vertex.uv[1]);
    env += acc.diffuse;
    sd.postadd += acc.specular;
}
#endif
