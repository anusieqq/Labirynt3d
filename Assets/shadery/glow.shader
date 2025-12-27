Shader "Custom/EmijaSwiatla"
{
    Properties
    {
        _MainTex ("Albedo", 2D) = "white" {}
        _EmissionColor ("Emission Color", Color) = (1,1,1,1)
        _EmissionIntensity ("Emission Intensity", Range(0,10)) = 1
    }

    SubShader
    {
        Tags { "RenderType"="Opaque" }
        LOD 200

        CGPROGRAM
        #pragma surface surf Standard fullforwardshadows

        sampler2D _MainTex;
        fixed4 _EmissionColor;
        float _EmissionIntensity;

        struct Input
        {
            float2 uv_MainTex;
        };

        void surf(Input IN, inout SurfaceOutputStandard o)
        {
            fixed4 c = tex2D(_MainTex, IN.uv_MainTex);
            o.Albedo = c.rgb;

            // Emisja (swiecenie)
            o.Emission = _EmissionColor.rgb * _EmissionIntensity;
        }
        ENDCG
    }

    FallBack "Diffuse"
}
