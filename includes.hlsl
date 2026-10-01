#ifdef UNITY_PASS_FORWARDBASE
#include "Packages/at.pimaker.ltcgi/Shaders/LTCGI_structs.cginc"

struct jp_lilxyzw_ltcgimodule_struct {
    half3 diffuse;
    half3 specular;
};

void jp_lilxyzw_ltcgimodule_diffuse(inout jp_lilxyzw_ltcgimodule_struct acc, in ltcgi_output output) {
    acc.diffuse += output.intensity * output.color;
}

void jp_lilxyzw_ltcgimodule_specular(inout jp_lilxyzw_ltcgimodule_struct acc, in ltcgi_output output) {
    acc.specular += output.intensity * output.color;
}

#define LTCGI_V2_CUSTOM_INPUT jp_lilxyzw_ltcgimodule_struct
#define LTCGI_V2_DIFFUSE_CALLBACK jp_lilxyzw_ltcgimodule_diffuse
#define LTCGI_V2_SPECULAR_CALLBACK jp_lilxyzw_ltcgimodule_specular

#include "Packages/at.pimaker.ltcgi/Shaders/LTCGI.cginc"
#endif
