; ============================================================================
; Function: sub_FFF60259
; Address:  0xFFF60259 - 0xFFF6032E (size=213 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF60A35 (sub_FFF60775) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF1AE70 (sub_FFF1AE70) [Code_Near_Call]
;   -> 0xFFF1AEBA (sub_FFF1AEBA) [Code_Near_Call]
;   -> 0xFFF5D1E4 (sub_FFF5D1E4) [Code_Near_Call]
; ============================================================================

sub_FFF60259:
  ; XREF IN: 0xFFF60A35(Code_Near_Call)
  FFF60259  6E6A              pushm   r6-r10
  FFF6025B  6040              sub     #4, sp
  FFF6025D  EF28              mov.l   r2, r8
  FFF6025F  A8B2              mov.l   8[r3], r2
  FFF60261  EF37              mov.l   r3, r7
  FFF60263  EF16              mov.l   r1, r6
  FFF60265  FB1290EFF9FF      mov.l   #unk_FFF9EF90, r1  ; XREF OUT: 0xFFF9EF90:unk_FFF9EF90
  FFF6026B  FB36FF            mov.l   #-1, r3
  FFF6026E  EF49              mov.l   r4, r9
  FFF60270  7F83              scmpu
  FFF60272  3AB900            beq.w   loc_FFF6032B  ; XREF OUT: 0xFFF6032B:loc_FFF6032B
  FFF60275  A8F2              mov.l   8[r7], r2
  FFF60277  FB1292EFF9FF      mov.l   #unk_FFF9EF92, r1  ; XREF OUT: 0xFFF9EF92:unk_FFF9EF92
  FFF6027D  FB36FF            mov.l   #-1, r3
  FFF60280  7F83              scmpu
  FFF60282  3AA900            beq.w   loc_FFF6032B  ; XREF OUT: 0xFFF6032B:loc_FFF6032B
  FFF60285  ED0A07            mov.l   4+arg_0[sp], r10
  FFF60288  ECA3              mov.l   [r10], r3
  FFF6028A  4763              cmp     r6, r3
  FFF6028C  2905              blt.b   loc_FFF60291  ; XREF OUT: 0xFFF60291:loc_FFF60291
  FFF6028E  389D00            bra.w   loc_FFF6032B  ; XREF OUT: 0xFFF6032B:loc_FFF6032B
loc_FFF60291:
  ; XREF IN: 0xFFF6028C(Code_Near_Jump)
  FFF60291  AA0C              mov.l   4+arg_8[sp], r4
  FFF60293  5845              movu.b  [r4], r5
  FFF60295  5B84              movu.b  r8, r4
  FFF60297  4745              cmp     r4, r5
  FFF60299  3B8E00            bne.w   loc_FFF60327  ; XREF OUT: 0xFFF60327:loc_FFF60327
  FFF6029C  6C33              shll    #3, r3
  FFF6029E  4B93              add     r9, r3
  FFF602A0  E1730B            mov.l   2Ch[r7], [r3]
  FFF602A3  99F5              mov.w   0Ch[r7], r5
  FFF602A5  6185              cmp     #8, r5
  FFF602A7  212D              bne.b   loc_FFF602D4  ; XREF OUT: 0xFFF602D4:loc_FFF602D4
  FFF602A9  A8F1              mov.l   8[r7], r1
  FFF602AB  6682              mov.l   #8, r2
  FFF602AD  05C3ABFB          bsr.a   sub_FFF1AE70  ; XREF OUT: 0xFFF1AE70:sub_FFF1AE70
  FFF602B1  6101              cmp     #0, r1
  FFF602B3  2021              beq.b   loc_FFF602D4  ; XREF OUT: 0xFFF602D4:loc_FFF602D4
  FFF602B5  A8F4              mov.l   8[r7], r4
  FFF602B7  5845              movu.b  [r4], r5
  FFF602B9  755532            cmp     #32h, r5 ; '2'
  FFF602BC  2118              bne.b   loc_FFF602D4  ; XREF OUT: 0xFFF602D4:loc_FFF602D4
  FFF602BE  B04D              movu.b  1[r4], r5
  FFF602C0  755530            cmp     #30h, r5 ; '0'
  FFF602C3  2111              bne.b   loc_FFF602D4  ; XREF OUT: 0xFFF602D4:loc_FFF602D4
  FFF602C5  F80600            mov.l   #0, 4+var_4[sp]
  FFF602C8  714202            add     #2, r4, r2
  FFF602CB  EF01              mov.l   sp, r1
  FFF602CD  6663              mov.l   #6, r3
  FFF602CF  05EBABFB          bsr.a   sub_FFF1AEBA  ; XREF OUT: 0xFFF1AEBA:sub_FFF1AEBA
  FFF602D3  0C                bra.s   loc_FFF602D7  ; XREF OUT: 0xFFF602D7:loc_FFF602D7
loc_FFF602D4:
  ; XREF IN: 0xFFF602A7(Code_Near_Jump), 0xFFF602B3(Code_Near_Jump), 0xFFF602BC(Code_Near_Jump), 0xFFF602C3(Code_Near_Jump)
  FFF602D4  F806FF            mov.l   #-1, 4+var_4[sp]
loc_FFF602D7:
  ; XREF IN: 0xFFF602D3(Code_Near_Jump)
  FFF602D7  ECA4              mov.l   [r10], r4
  FFF602D9  6249              add     #4, r9
  FFF602DB  6C34              shll    #3, r4
  FFF602DD  4B49              add     r4, r9
  FFF602DF  E009              mov.l   4+var_4[sp], [r9]
  FFF602E1  FBF298140000      mov.l   #byte_1498, r15  ; XREF OUT: 0x00001498:byte_1498
  FFF602E7  ECF4              mov.l   [r15], r4
  FFF602E9  A8F2              mov.l   8[r7], r2
  FFF602EB  5C45              movu.w  [r4], r5
  FFF602ED  7705FFFF00        cmp     #0FFFFh, r5
  FFF602F2  2124              bne.b   loc_FFF60316  ; XREF OUT: 0xFFF60316:loc_FFF60316
  FFF602F4  FB1227160100      mov.l   #byte_11627, r1  ; XREF OUT: 0x00011627:byte_11627
  FFF602FA  FB36FF            mov.l   #-1, r3
  FFF602FD  7F83              scmpu
  FFF602FF  2117              bne.b   loc_FFF60316  ; XREF OUT: 0xFFF60316:loc_FFF60316
  FFF60301  FBF298140000      mov.l   #byte_1498, r15  ; XREF OUT: 0x00001498:byte_1498
  FFF60307  ECA5              mov.l   [r10], r5
  FFF60309  ECF4              mov.l   [r15], r4
  FFF6030B  D345              mov.w   r5, [r4]
  FFF6030D  FB429C140000      mov.l   #byte_149C, r4  ; XREF OUT: 0x0000149C:byte_149C
  FFF60313  E1740B            mov.l   2Ch[r7], [r4]
loc_FFF60316:
  ; XREF IN: 0xFFF602F2(Code_Near_Jump), 0xFFF602FF(Code_Near_Jump)
  FFF60316  AA05              mov.l   4+arg_4[sp], r5
  FFF60318  B37A              movu.b  0Dh[r7], r2
  FFF6031A  EC53              mov.l   [r5], r3
  FFF6031C  A8F1              mov.l   8[r7], r1
  FFF6031E  39C6CE            bsr.w   sub_FFF5D1E4  ; XREF OUT: 0xFFF5D1E4:sub_FFF5D1E4
  FFF60321  AA05              mov.l   4+arg_4[sp], r5
  FFF60323  E351              mov.l   r1, [r5]
  FFF60325  ECA3              mov.l   [r10], r3
loc_FFF60327:
  ; XREF IN: 0xFFF60299(Code_Near_Jump)
  FFF60327  6213              add     #1, r3
  FFF60329  E3A3              mov.l   r3, [r10]
loc_FFF6032B:
  ; XREF IN: 0xFFF60272(Code_Near_Jump), 0xFFF60282(Code_Near_Jump), 0xFFF6028E(Code_Near_Jump)
  FFF6032B  3F6A06            rtsd    #18h, r6-r10
