Shader "Custom/NormalMapa"
{
    Properties
    {
        _MainTex ("Base Texture", 2D) = "white" {}
        _NormalMap ("Normal Map", 2D) = "bump" {}
        _Color ("Tint Color", Color) = (1,1,1,1)
    }
    SubShader
    {
        Tags { "RenderType"="Opaque" }
        LOD 300

        CGPROGRAM
        #pragma surface surf Lambert normalmap

        sampler2D _MainTex;
        sampler2D _NormalMap;
        fixed4 _Color;

        struct Input
        {
            float2 uv_MainTex;
            float2 uv_NormalMap;
        };

        void surf (Input IN, inout SurfaceOutput o)
        {
            fixed4 tex = tex2D(_MainTex, IN.uv_MainTex);
            fixed4 bump = tex2D(_NormalMap, IN.uv_NormalMap);

            o.Albedo = tex.rgb * _Color.rgb;
            o.Normal = UnpackNormal(bump);
        }
        ENDCG
    }
    FallBack "Bumped Diffuse"
}
