; ============================================================================
; Function: sub_20E07
; Address:  0x00020E07 - 0x00020E59 (size=82 bytes, chunks=1)
; Callers (1):
;   <- 0x0002999D (sub_298B1) [Code_Near_Call]
; ============================================================================

sub_20E07:
  ; XREF IN: 0x0002999D(Code_Near_Call)
  00020E07  90A0              mov     XAR2, AC0
  00020E09  900C              mov     AC0, XAR4
  00020E0B  7600FFB8          mov     #0FFh, AR3
  00020E0F  5166              || psh T2
  00020E11  160019            mov     #1, BRC0
  00020E14  3D06              || mov #0, T2
  00020E16  7600FF58          mov     #0FFh, T1
  00020E1A  FB0100FF          mov     #0FFh, *AR0
  00020E1E  1405C4            aadd    #5, AR4
  00020E21  0F0007            || rptb loc_20E2B  ; XREF OUT: 0x00020E2B:loc_20E2B
  00020E24  AA81              mov     *AR4, AR2
  00020E26  12ACB0            cmp     AR2 != AR3, TC1
  00020E29  6364              bcc     loc_20E31, TC1  ; XREF OUT: 0x00020E31:loc_20E31
loc_20E2B:
  ; XREF IN: 0x00020E21(Data_Informational)
  00020E2B  B483              amar    *AR4+
  00020E2D  4116              || add #1, T2
  00020E2F  4A17              b       loc_20E48  ; XREF OUT: 0x00020E48:loc_20E48
loc_20E31:
  ; XREF IN: 0x00020E29(Code_Near_Jump)
  00020E31  2261              mov     T2, AC1
  00020E33  5010              sftl    AC1, #1
  00020E35  2410              add     AC1, AC0
  00020E37  900B              mov     AC0, XAR3
  00020E39  CA01              mov     AR2, *AR0
  00020E3B  A07F              mov     *(AR3-T0B), AC0
  00020E3D  D66D000008        add     *AR3(#8), AC0
  00020E42  4440              sfts    AC0, #-1
  00020E44  C021              mov     AC0, *AR1
  00020E46  A501              mov     *AR0, T1
loc_20E48:
  ; XREF IN: 0x00020E2F(Code_Near_Jump)
  00020E48  7600FF98          mov     #0FFh, AR1
  00020E4C  3C04              mov     #0, T0
  00020E4E  5062              pop     T2
  00020E50  125090            cmp     T1 == AR1, TC1
  00020E53  3C14              mov     #1, T0
  00020E55  9EF4              xccpart !TC1
  00020E57  4804              ret
