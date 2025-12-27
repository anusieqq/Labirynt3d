Shader "Custom/PortalEffect"
{
    Properties
    {
        _MainTex ("Texture", 2D) = "white" {}
        _NoiseTex ("Noise Texture", 2D) = "white" {}
        _PrimaryColor ("Primary Color", Color) = (0.5, 0.0, 1.0, 1.0)
        _SecondaryColor ("Secondary Color", Color) = (0.0, 0.5, 1.0, 1.0)
        _EdgeColor ("Edge Color", Color) = (1.0, 1.0, 1.0, 1.0)
        _RotationSpeed ("Rotation Speed", Range(0.1, 10.0)) = 1.0
        _SwirlingSpeed ("Swirling Speed", Range(0.1, 10.0)) = 2.0
        _SwirlingAmount ("Swirling Amount", Range(1.0, 20.0)) = 10.0
        _EdgeWidth ("Edge Width", Range(0.0, 0.5)) = 0.05
        _Distortion ("Distortion", Range(0.0, 5.0)) = 1.0
        _Brightness ("Brightness", Range(0.5, 3.0)) = 1.0
    }
    
    SubShader
    {
        Tags { "Queue" = "Transparent" "RenderType" = "Transparent" }
        LOD 100
        
        Blend SrcAlpha OneMinusSrcAlpha
        ZWrite Off
        Cull Off
        
        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "UnityCG.cginc"
            
            struct appdata
            {
                float4 vertex : POSITION;
                float2 uv : TEXCOORD0;
            };
            
            struct v2f
            {
                float2 uv : TEXCOORD0;
                float4 vertex : SV_POSITION;
            };
            
            sampler2D _MainTex;
            sampler2D _NoiseTex;
            float4 _MainTex_ST;
            float4 _PrimaryColor;
            float4 _SecondaryColor;
            float4 _EdgeColor;
            float _RotationSpeed;
            float _SwirlingSpeed;
            float _SwirlingAmount;
            float _EdgeWidth;
            float _Distortion;
            float _Brightness;
            
            v2f vert (appdata v)
            {
                v2f o;
                o.vertex = UnityObjectToClipPos(v.vertex);
                o.uv = TRANSFORM_TEX(v.uv, _MainTex);
                return o;
            }
            
            float2 rotateUV(float2 uv, float rotation)
            {
                float mid = 0.5;
                float sinX = sin(rotation);
                float cosX = cos(rotation);
                return float2(
                    cosX * (uv.x - mid) + sinX * (uv.y - mid) + mid,
                    cosX * (uv.y - mid) - sinX * (uv.x - mid) + mid
                );
            }
            
            fixed4 frag (v2f i) : SV_Target
            {
                // Centralizacja koordynatów UV (od -1 do 1)
                float2 centeredUV = i.uv - 0.5;
                float distanceFromCenter = length(centeredUV);
                
                // Rotacja
                float rotationAngle = _Time.y * _RotationSpeed;
                float2 rotatedUV = rotateUV(i.uv, rotationAngle);
                
                // Wir
                float angle = atan2(centeredUV.y, centeredUV.x);
                float spiral = angle / (3.14159 * 2.0);
                spiral += _Time.y * _SwirlingSpeed;
                
                // Dodanie efektu wiru
                float2 swirlUV = centeredUV;
                float swirl = distanceFromCenter * _SwirlingAmount;
                float s = sin(spiral * swirl);
                float c = cos(spiral * swirl);
                swirlUV = float2(
                    centeredUV.x * c - centeredUV.y * s,
                    centeredUV.x * s + centeredUV.y * c
                );
                swirlUV += 0.5;
                
                // Noise tekstura dla wi?kszej ró?norodno?ci
                float2 noiseUV = rotatedUV + _Time.y * 0.1;
                float noise = tex2D(_NoiseTex, noiseUV).r;
                
                // Zastosowanie zniekszta?cenia
                float2 distortedUV = swirlUV + noise * _Distortion * 0.05;
                
                // Gradienty kolorów
                float gradient = smoothstep(0.0, 1.0, distanceFromCenter * 2.0);
                fixed4 col = lerp(_PrimaryColor, _SecondaryColor, gradient + sin(_Time.y + distanceFromCenter * 10.0) * 0.2);
                
                // Dodanie efektu kraw?dzi
                float edge = smoothstep(0.5 - _EdgeWidth, 0.5, distanceFromCenter);
                col = lerp(col, _EdgeColor, edge);
                
                // Maska okr?gu portalu (alfa zmniejsza si? od ?rodka do kraw?dzi)
                float alpha = 1.0 - smoothstep(0.45, 0.5, distanceFromCenter);
                
                // Dodanie ?wiec?cego efektu
                col.rgb *= _Brightness;
                col.rgb += _EdgeColor.rgb * pow(edge, 3) * 2.0;
                
                // Pulsacyjny efekt
                float pulse = 0.5 + 0.5 * sin(_Time.y * 2.0);
                col.rgb += _PrimaryColor.rgb * pulse * 0.3 * (1.0 - distanceFromCenter * 2.0);
                
                col.a = alpha;
                return col;
            }
            ENDCG
        }
    }
    FallBack "Diffuse"
}