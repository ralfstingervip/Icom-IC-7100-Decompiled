; ============================================================================
; Function: sub_FFF5FC53
; Address:  0xFFF5FC53 - 0xFFF5FD0A (size=183 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF78E48 (sub_FFF78E48) [Code_Near_Call]
;   -> 0xFFF78A9E (sub_FFF78A9E) [Code_Near_Call]
;   -> 0xFFF79322 (sub_FFF79322) [Code_Near_Call]
;   -> 0xFFF792EB (sub_FFF792EB) [Code_Near_Call]
; ============================================================================

sub_FFF5FC53:
  ; XREF IN: 0xFFF876B8(Data_Offset)
  FFF5FC53  6E68              pushm   r6-r8
  FFF5FC55  710094            add     #-6Ch, sp, sp
  FFF5FC58  ED0721            mov.l   6Ch+arg_8[sp], r7
  FFF5FC5B  FB8290EFF9FF      mov.l   #unk_FFF9EF90, r8  ; XREF OUT: 0xFFF9EF90:unk_FFF9EF90
  FFF5FC61  EF82              mov.l   r8, r2
  FFF5FC63  FB36FF            mov.l   #-1, r3
  FFF5FC66  EF71              mov.l   r7, r1
  FFF5FC68  7F83              scmpu
  FFF5FC6A  3A9900            beq.w   loc_FFF5FD03  ; XREF OUT: 0xFFF5FD03:loc_FFF5FD03
  FFF5FC6D  FB2292EFF9FF      mov.l   #unk_FFF9EF92, r2  ; XREF OUT: 0xFFF9EF92:unk_FFF9EF92
  FFF5FC73  FB36FF            mov.l   #-1, r3
  FFF5FC76  EF71              mov.l   r7, r1
  FFF5FC78  7F83              scmpu
  FFF5FC7A  3A8900            beq.w   loc_FFF5FD03  ; XREF OUT: 0xFFF5FD03:loc_FFF5FD03
  FFF5FC7D  ED0222            mov.l   6Ch+arg_C[sp], r2
  FFF5FC80  EF71              mov.l   r7, r1
  FFF5FC82  05C69101          bsr.a   sub_FFF78E48  ; XREF OUT: 0xFFF78E48:sub_FFF78E48
  FFF5FC86  EF16              mov.l   r1, r6
  FFF5FC88  7601F5B9          cmp     #-460Bh, r1
  FFF5FC8C  2172              bne.b   loc_FFF5FCFE  ; XREF OUT: 0xFFF5FCFE:loc_FFF5FCFE
  FFF5FC8E  ED0422            mov.l   6Ch+arg_C[sp], r4
  FFF5FC91  FB3A0001          mov.l   #100h, r3
  FFF5FC95  6602              mov.l   #0, r2
  FFF5FC97  EF71              mov.l   r7, r1
  FFF5FC99  05058E01          bsr.a   sub_FFF78A9E  ; XREF OUT: 0xFFF78A9E:sub_FFF78A9E
  FFF5FC9D  EF17              mov.l   r1, r7
  FFF5FC9F  A400              mov.l   sp, 6Ch+var_2C[sp]
  FFF5FCA1  F9052237          mov.w   #37h, 6Ch+var_28[sp] ; '7'
  FFF5FCA5  3E8900            mov.l   #0, 6Ch+var_8[sp]
  FFF5FCA8  2E48              bra.b   loc_FFF5FCF0  ; XREF OUT: 0xFFF5FCF0:loc_FFF5FCF0
loc_FFF5FCAA:
  ; XREF IN: 0xFFF5FCF4(Code_Near_Jump)
  FFF5FCAA  EF71              mov.l   r7, r1
  FFF5FCAC  710238            add     #6Ch+var_34, sp, r2
  FFF5FCAF  05739601          bsr.a   sub_FFF79322  ; XREF OUT: 0xFFF79322:sub_FFF79322
  FFF5FCB3  6101              cmp     #0, r1
  FFF5FCB5  2B41              ble.b   loc_FFF5FCF6  ; XREF OUT: 0xFFF5FCF6:loc_FFF5FCF6
  FFF5FCB7  590546            movu.b  6Ch+var_26[sp], r5
  FFF5FCBA  6115              cmp     #1, r5
  FFF5FCBC  201F              beq.b   loc_FFF5FCDB  ; XREF OUT: 0xFFF5FCDB:loc_FFF5FCDB
  FFF5FCBE  6125              cmp     #2, r5
  FFF5FCC0  211F              bne.b   loc_FFF5FCDF  ; XREF OUT: 0xFFF5FCDF:loc_FFF5FCDF
  FFF5FCC2  AC02              mov.l   6Ch+var_2C[sp], r2
  FFF5FCC4  EF81              mov.l   r8, r1
  FFF5FCC6  FB36FF            mov.l   #-1, r3
  FFF5FCC9  7F83              scmpu
  FFF5FCCB  2014              beq.b   loc_FFF5FCDF  ; XREF OUT: 0xFFF5FCDF:loc_FFF5FCDF
  FFF5FCCD  AC02              mov.l   6Ch+var_2C[sp], r2
  FFF5FCCF  FB1292EFF9FF      mov.l   #unk_FFF9EF92, r1  ; XREF OUT: 0xFFF9EF92:unk_FFF9EF92
  FFF5FCD5  FB36FF            mov.l   #-1, r3
  FFF5FCD8  7F83              scmpu
  FFF5FCDA  15                beq.s   loc_FFF5FCDF  ; XREF OUT: 0xFFF5FCDF:loc_FFF5FCDF
loc_FFF5FCDB:
  ; XREF IN: 0xFFF5FCBC(Code_Near_Jump)
  FFF5FCDB  FB6A7DB9          mov.l   #-4683h, r6
loc_FFF5FCDF:
  ; XREF IN: 0xFFF5FCC0(Code_Near_Jump), 0xFFF5FCCB(Code_Near_Jump), 0xFFF5FCDA(Code_Near_Jump)
  FFF5FCDF  AC01              mov.l   6Ch+var_2C[sp], r1
  FFF5FCE1  754337            mov.l   #37h, r3 ; '7'
  FFF5FCE4  6602              mov.l   #0, r2
  FFF5FCE6  7F88              sstr.b
  FFF5FCE8  F9052237          mov.w   #37h, 6Ch+var_28[sp] ; '7'
  FFF5FCEC  E5001A19          mov.l   6Ch+var_4[sp], 6Ch+var_8[sp]
loc_FFF5FCF0:
  ; XREF IN: 0xFFF5FCA8(Code_Near_Jump)
  FFF5FCF0  76067DB9          cmp     #-4683h, r6
  FFF5FCF4  21B6              bne.b   loc_FFF5FCAA  ; XREF OUT: 0xFFF5FCAA:loc_FFF5FCAA
loc_FFF5FCF6:
  ; XREF IN: 0xFFF5FCB5(Code_Near_Jump)
  FFF5FCF6  6602              mov.l   #0, r2
  FFF5FCF8  EF71              mov.l   r7, r1
  FFF5FCFA  05F19501          bsr.a   sub_FFF792EB  ; XREF OUT: 0xFFF792EB:sub_FFF792EB
loc_FFF5FCFE:
  ; XREF IN: 0xFFF5FC8C(Code_Near_Jump)
  FFF5FCFE  EF61              mov.l   r6, r1
  FFF5FD00  3F681E            rtsd    #78h, r6-r8 ; 'x'
loc_FFF5FD03:
  ; XREF IN: 0xFFF5FC6A(Code_Near_Jump), 0xFFF5FC7A(Code_Near_Jump)
  FFF5FD03  FB1A7CB9          mov.l   #-4684h, r1
  FFF5FD07  3F681E            rtsd    #78h, r6-r8
