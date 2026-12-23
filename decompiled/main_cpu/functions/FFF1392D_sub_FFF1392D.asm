; ============================================================================
; Function: sub_FFF1392D
; Address:  0xFFF1392D - 0xFFF13AA0 (size=371 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B7B0 (sub_FFF1B771) [Code_Near_Call]
; ============================================================================

sub_FFF1392D:
  ; XREF IN: 0xFFF1B7B0(Code_Near_Call)
  FFF1392D  FB3E102008        mov.l   #byte_82010, r3  ; XREF OUT: 0x00082010:byte_82010
  FFF13932  F238FF03          bclr    #0, 3FFh[r3].b
  FFF13936  A8BD              mov.l   0Ch[r3], r5
  FFF13938  FBF2FFFFFFF0      mov.l   #-0F000001h, r15
  FFF1393E  7625FFF8          and     #-701h, r5
  FFF13942  A0BD              mov.l   r5, 0Ch[r3]
  FFF13944  A8BC              mov.l   0Ch[r3], r4
  FFF13946  FB1E022508        mov.l   #byte_82502, r1  ; XREF OUT: 0x00082502:byte_82502
  FFF1394B  7624FF8F          and     #-7001h, r4
  FFF1394F  78C4              bset    #0Ch, r4
  FFF13951  A0BC              mov.l   r4, 0Ch[r3]
  FFF13953  A8BD              mov.l   0Ch[r3], r5
  FFF13955  FB2E007008        mov.l   #ICU_IR_BASE, r2  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF1395A  7725FFFFF8        and     #-70001h, r5
  FFF1395F  A0BD              mov.l   r5, 0Ch[r3]
  FFF13961  A8BD              mov.l   0Ch[r3], r5
  FFF13963  53F5              and     r15, r5
  FFF13965  A0BD              mov.l   r5, 0Ch[r3]
  FFF13967  ED34FE            mov.l   3F8h[r3], r4
  FFF1396A  7524C0            and     #-40h, r4
  FFF1396D  75342A            or      #2Ah, r4 ; '*'
  FFF13970  E734FE            mov.l   r4, 3F8h[r3]
  FFF13973  ED35FE            mov.l   3F8h[r3], r5
  FFF13976  7425FFFFFFFC      and     #-3000001h, r5
  FFF1397C  E735FE            mov.l   r5, 3F8h[r3]
  FFF1397F  F238FF03          bclr    #0, 3FFh[r3].b
  FFF13983  F230FD03          bset    #0, 3FDh[r3].b
  FFF13987  F11609            bset    #6, 9[r1].b
  FFF1398A  F128C7            bclr    #0, 0C7h[r2].b
  FFF1398D  5A257103          movu.b  371h[r2], r5
  FFF13991  FB3E202008        mov.l   #byte_82020, r3  ; XREF OUT: 0x00082020:byte_82020
  FFF13996  7625F800          and     #0F8h, r5
  FFF1399A  6535              or      #3, r5
  FFF1399C  CB257103          mov.b   r5, 371h[r2]
  FFF139A0  F2271802          bset    #7, 218h[r2].b
  FFF139A4  F238F703          bclr    #0, 3F7h[r3].b
  FFF139A8  A8BC              mov.l   0Ch[r3], r4
  FFF139AA  7624FFF8          and     #-701h, r4
  FFF139AE  7884              bset    #8, r4
  FFF139B0  A0BC              mov.l   r4, 0Ch[r3]
  FFF139B2  A8BD              mov.l   0Ch[r3], r5
  FFF139B4  7625FF8F          and     #-7001h, r5
  FFF139B8  A0BD              mov.l   r5, 0Ch[r3]
  FFF139BA  A8BD              mov.l   0Ch[r3], r5
  FFF139BC  7725FFFFF8        and     #-70001h, r5
  FFF139C1  A0BD              mov.l   r5, 0Ch[r3]
  FFF139C3  A8BD              mov.l   0Ch[r3], r5
  FFF139C5  53F5              and     r15, r5
  FFF139C7  A0BD              mov.l   r5, 0Ch[r3]
  FFF139C9  ED34FC            mov.l   3F0h[r3], r4
  FFF139CC  7524C0            and     #-40h, r4
  FFF139CF  753427            or      #27h, r4 ; '''
  FFF139D2  E734FC            mov.l   r4, 3F0h[r3]
  FFF139D5  ED35FC            mov.l   3F0h[r3], r5
  FFF139D8  7425FFFFFFFC      and     #-3000001h, r5
  FFF139DE  E735FC            mov.l   r5, 3F0h[r3]
  FFF139E1  F238F703          bclr    #0, 3F7h[r3].b
  FFF139E5  F230F503          bset    #0, 3F5h[r3].b
  FFF139E9  F11509            bset    #5, 9[r1].b
  FFF139EC  F128C8            bclr    #0, 0C8h[r2].b
  FFF139EF  5A257203          movu.b  372h[r2], r5
  FFF139F3  FB3E208308        mov.l   #byte_88320, r3  ; XREF OUT: 0x00088320:byte_88320
  FFF139F8  7625F800          and     #0F8h, r5
  FFF139FC  6535              or      #3, r5
  FFF139FE  CB257203          mov.b   r5, 372h[r2]
  FFF13A02  F2201902          bset    #0, 219h[r2].b
  FFF13A06  F03F              bclr    #7, [r3].b
  FFF13A08  F036              bset    #6, [r3].b
  FFF13A0A  F03E              bclr    #6, [r3].b
  FFF13A0C  F1380B            bclr    #0, 0Bh[r3].b
  FFF13A0F  3C3AAA            mov.b   #-56h, 0Ah[r3]
  FFF13A12  3C3609            mov.b   #9, 6[r3]
  FFF13A15  B0B5              movu.b  2[r3], r5
  FFF13A17  7541E0            mov.l   #-20h, r1
  FFF13A1A  76258F00          and     #8Fh, r5
  FFF13A1E  7855              bset    #5, r5
  FFF13A20  80B5              mov.b   r5, 2[r3]
  FFF13A22  B435              movu.b  10h[r3], r5
  FFF13A24  FB2E01C008        mov.l   #byte_8C001, r2  ; XREF OUT: 0x0008C001:byte_8C001
  FFF13A29  5315              and     r1, r5
  FFF13A2B  7845              bset    #4, r5
  FFF13A2D  8435              mov.b   r5, 10h[r3]
  FFF13A2F  B43D              movu.b  11h[r3], r5
  FFF13A31  5315              and     r1, r5
  FFF13A33  6575              or      #7, r5
  FFF13A35  843D              mov.b   r5, 11h[r3]
  FFF13A37  F12460            bset    #4, 60h[r2].b
  FFF13A3A  F12560            bset    #5, 60h[r2].b
  FFF13A3D  81B9              mov.b   r1, 7[r3]
  FFF13A3F  F037              bset    #7, [r3].b
  FFF13A41  FB3E008308        mov.l   #byte_88300, r3  ; XREF OUT: 0x00088300:byte_88300
  FFF13A46  F03F              bclr    #7, [r3].b
  FFF13A48  F036              bset    #6, [r3].b
  FFF13A4A  F03E              bclr    #6, [r3].b
  FFF13A4C  F1380B            bclr    #0, 0Bh[r3].b
  FFF13A4F  3C3AAA            mov.b   #-56h, 0Ah[r3]
  FFF13A52  3C3609            mov.b   #9, 6[r3]
  FFF13A55  B0B5              movu.b  2[r3], r5
  FFF13A57  76258F00          and     #8Fh, r5
  FFF13A5B  7855              bset    #5, r5
  FFF13A5D  80B5              mov.b   r5, 2[r3]
  FFF13A5F  B435              movu.b  10h[r3], r5
  FFF13A61  5315              and     r1, r5
  FFF13A63  7845              bset    #4, r5
  FFF13A65  8435              mov.b   r5, 10h[r3]
  FFF13A67  B43D              movu.b  11h[r3], r5
  FFF13A69  5315              and     r1, r5
  FFF13A6B  6575              or      #7, r5
  FFF13A6D  843D              mov.b   r5, 11h[r3]
  FFF13A6F  F13404            bset    #4, 4[r3].b
  FFF13A72  F12660            bset    #6, 60h[r2].b
  FFF13A75  F12760            bset    #7, 60h[r2].b
  FFF13A78  81B9              mov.b   r1, 7[r3]
  FFF13A7A  F037              bset    #7, [r3].b
  FFF13A7C  FB12C6D70000      mov.l   #byte_D7C6, r1  ; XREF OUT: 0x0000D7C6:byte_D7C6
  FFF13A82  7543A0            mov.l   #-60h, r3
  FFF13A85  6602              mov.l   #0, r2
  FFF13A87  7F88              sstr.b
  FFF13A89  FB1266D80000      mov.l   #byte_D866, r1  ; XREF OUT: 0x0000D866:byte_D866
  FFF13A8F  7543A0            mov.l   #-60h, r3
  FFF13A92  6602              mov.l   #0, r2
  FFF13A94  7F88              sstr.b
  FFF13A96  FB42938D0000      mov.l   #byte_8D93, r4  ; XREF OUT: 0x00008D93:byte_8D93
  FFF13A9C  F84400            mov.b   #0, [r4]
  FFF13A9F  02                rts
