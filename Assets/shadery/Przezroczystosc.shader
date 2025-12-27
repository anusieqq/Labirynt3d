Shader "Custom/PrzezroczystosciNormalMapa"
{
    Properties
    {
        _Color ("Main Color", Color) = (1,1,1,1)
        _MainTex ("Base Texture", 2D) = "white" {}
        _NormalMap ("Normal Map", 2D) = "bump" {}
        _Transparency ("Transparency", Range(0.0, 1.0)) = 0.5
    }

    SubShader
    {
        Tags { "Queue"="Transparent" "RenderType"="Transparent" }

        Blend SrcAlpha OneMinusSrcAlpha
        ZWrite Off
        Cull Back

        CGPROGRAM
        #pragma surface surf Standard fullforwardshadows alpha:fade addshadow
        #pragma target 3.0

        sampler2D _MainTex;
        sampler2D _NormalMap;
        fixed4 _Color;
        float _Transparency;

        struct Input
        {
            float2 uv_MainTex;
            float2 uv_NormalMap;
        };

        void surf(Input IN, inout SurfaceOutputStandard o)
        {
            fixed4 tex = tex2D(_MainTex, IN.uv_MainTex);
            fixed4 bump = tex2D(_NormalMap, IN.uv_NormalMap);

            o.Albedo = tex.rgb * _Color.rgb;
            o.Normal = UnpackNormal(bump);
            o.Alpha = 1.0 - _Transparency;
        }
        ENDCG
    }

    FallBack "Transparent/Diffuse"
}
