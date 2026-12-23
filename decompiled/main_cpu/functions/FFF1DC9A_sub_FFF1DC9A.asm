; ============================================================================
; Function: sub_FFF1DC9A
; Address:  0xFFF1DC9A - 0xFFF1DD54 (size=186 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1DED6 (sub_FFF1DECF) [Code_Near_Call]
; ============================================================================

sub_FFF1DC9A:
  ; XREF IN: 0xFFF1DED6(Code_Near_Call)
  FFF1DC9A  FB4216DA0000      mov.l   #byte_DA16, r4  ; XREF OUT: 0x0000DA16:byte_DA16
  FFF1DCA0  B24D              movu.b  9[r4], r5
  FFF1DCA2  61A5              cmp     #0Ah, r5
  FFF1DCA4  2805              bge.b   loc_FFF1DCA9  ; XREF OUT: 0xFFF1DCA9:loc_FFF1DCA9
  FFF1DCA6  38AD00            bra.w   loc_FFF1DD53  ; XREF OUT: 0xFFF1DD53:loc_FFF1DD53
loc_FFF1DCA9:
  ; XREF IN: 0xFFF1DCA4(Code_Near_Jump)
  FFF1DCA9  3C4900            mov.b   #0, 9[r4]
  FFF1DCAC  FB4E608008        mov.l   #byte_88060, r4  ; XREF OUT: 0x00088060:byte_88060
  FFF1DCB1  B8C5              movu.w  4[r4], r5
  FFF1DCB3  6602              mov.l   #0, r2
  FFF1DCB5  6A25              shar    #2, r5
  FFF1DCB7  5F54              movu.w  r5, r4
  FFF1DCB9  EF41              mov.l   r4, r1
  FFF1DCBB  7554E6            cmp     #-1Ah, r4
  FFF1DCBE  2249              bgeu.b  loc_FFF1DD07  ; XREF OUT: 0xFFF1DD07:loc_FFF1DD07
  FFF1DCC0  7551CA            cmp     #-36h, r1
  FFF1DCC3  2309              bltu.b  loc_FFF1DCCC  ; XREF OUT: 0xFFF1DCCC:loc_FFF1DCCC
  FFF1DCC5  6612              mov.l   #1, r2
  FFF1DCC7  7545DC            mov.l   #-24h, r5
  FFF1DCCA  2E36              bra.b   loc_FFF1DD00  ; XREF OUT: 0xFFF1DD00:loc_FFF1DD00
loc_FFF1DCCC:
  ; XREF IN: 0xFFF1DCC3(Code_Near_Jump)
  FFF1DCCC  7551AF            cmp     #-51h, r1
  FFF1DCCF  2309              bltu.b  loc_FFF1DCD8  ; XREF OUT: 0xFFF1DCD8:loc_FFF1DCD8
  FFF1DCD1  6622              mov.l   #2, r2
  FFF1DCD3  7545C3            mov.l   #-3Dh, r5
  FFF1DCD6  2E2A              bra.b   loc_FFF1DD00  ; XREF OUT: 0xFFF1DD00:loc_FFF1DD00
loc_FFF1DCD8:
  ; XREF IN: 0xFFF1DCCF(Code_Near_Jump)
  FFF1DCD8  755190            cmp     #-70h, r1
  FFF1DCDB  2309              bltu.b  loc_FFF1DCE4  ; XREF OUT: 0xFFF1DCE4:loc_FFF1DCE4
  FFF1DCDD  6632              mov.l   #3, r2
  FFF1DCDF  7545A7            mov.l   #-59h, r5
  FFF1DCE2  2E1E              bra.b   loc_FFF1DD00  ; XREF OUT: 0xFFF1DD00:loc_FFF1DD00
loc_FFF1DCE4:
  ; XREF IN: 0xFFF1DCDB(Code_Near_Jump)
  FFF1DCE4  755167            cmp     #67h, r1 ; 'g'
  FFF1DCE7  2309              bltu.b  loc_FFF1DCF0  ; XREF OUT: 0xFFF1DCF0:loc_FFF1DCF0
  FFF1DCE9  6642              mov.l   #4, r2
  FFF1DCEB  754580            mov.l   #-80h, r5
  FFF1DCEE  2E12              bra.b   loc_FFF1DD00  ; XREF OUT: 0xFFF1DD00:loc_FFF1DD00
loc_FFF1DCF0:
  ; XREF IN: 0xFFF1DCE7(Code_Near_Jump)
  FFF1DCF0  755127            cmp     #27h, r1 ; '''
  FFF1DCF3  2308              bltu.b  loc_FFF1DCFB  ; XREF OUT: 0xFFF1DCFB:loc_FFF1DCFB
  FFF1DCF5  6652              mov.l   #5, r2
  FFF1DCF7  75454D            mov.l   #4Dh, r5 ; 'M'
  FFF1DCFA  0E                bra.s   loc_FFF1DD00  ; XREF OUT: 0xFFF1DD00:loc_FFF1DD00
loc_FFF1DCFB:
  ; XREF IN: 0xFFF1DCF3(Code_Near_Jump)
  FFF1DCFB  6662              mov.l   #6, r2
  FFF1DCFD  75451E            mov.l   #1Eh, r5
loc_FFF1DD00:
  ; XREF IN: 0xFFF1DCCA(Code_Near_Jump), 0xFFF1DCD6(Code_Near_Jump), 0xFFF1DCE2(Code_Near_Jump), 0xFFF1DCEE(Code_Near_Jump), 0xFFF1DCFA(Code_Near_Jump)
  FFF1DD00  4754              cmp     r5, r4
  FFF1DD02  2B05              ble.b   loc_FFF1DD07  ; XREF OUT: 0xFFF1DD07:loc_FFF1DD07
  FFF1DD04  7542FF            mov.l   #-1, r2
loc_FFF1DD07:
  ; XREF IN: 0xFFF1DCBE(Code_Near_Jump), 0xFFF1DD02(Code_Near_Jump)
  FFF1DD07  FB3203AB0000      mov.l   #byte_AB03, r3  ; XREF OUT: 0x0000AB03:byte_AB03
  FFF1DD0D  5835              movu.b  [r3], r5
  FFF1DD0F  C332              mov.b   r2, [r3]
  FFF1DD11  FB32E0FAF7FF      mov.l   #unk_FFF7FAE0, r3  ; XREF OUT: 0xFFF7FAE0:unk_FFF7FAE0
  FFF1DD17  EC34              mov.l   [r3], r4
  FFF1DD19  5843              movu.b  [r4], r3
  FFF1DD1B  4752              cmp     r5, r2
  FFF1DD1D  211B              bne.b   loc_FFF1DD38  ; XREF OUT: 0xFFF1DD38:loc_FFF1DD38
  FFF1DD1F  7552FF            cmp     #-1, r2
  FFF1DD22  2016              beq.b   loc_FFF1DD38  ; XREF OUT: 0xFFF1DD38:loc_FFF1DD38
  FFF1DD24  FB42E0FAF7FF      mov.l   #unk_FFF7FAE0, r4  ; XREF OUT: 0xFFF7FAE0:unk_FFF7FAE0
  FFF1DD2A  514304            and     4[r4], r3
  FFF1DD2D  FB42E5FAF7FF      mov.l   #unk_FFF7FAE5, r4  ; XREF OUT: 0xFFF7FAE5:unk_FFF7FAE5
  FFF1DD33  FEC245            movu.b  [r2, r4], r5
  FFF1DD36  5753              or      r5, r3
loc_FFF1DD38:
  ; XREF IN: 0xFFF1DD1D(Code_Near_Jump), 0xFFF1DD22(Code_Near_Jump)
  FFF1DD38  75514E            cmp     #4Eh, r1 ; 'N'
  FFF1DD3B  2305              bltu.b  loc_FFF1DD40  ; XREF OUT: 0xFFF1DD40:loc_FFF1DD40
  FFF1DD3D  75233F            and     #3Fh, r3 ; '?'
loc_FFF1DD40:
  ; XREF IN: 0xFFF1DD3B(Code_Near_Jump)
  FFF1DD40  75514E            cmp     #4Eh, r1 ; 'N'
  FFF1DD43  2406              bgtu.b  loc_FFF1DD49  ; XREF OUT: 0xFFF1DD49:loc_FFF1DD49
  FFF1DD45  7623C300          and     #0C3h, r3
loc_FFF1DD49:
  ; XREF IN: 0xFFF1DD43(Code_Near_Jump)
  FFF1DD49  FB42E0FAF7FF      mov.l   #unk_FFF7FAE0, r4  ; XREF OUT: 0xFFF7FAE0:unk_FFF7FAE0
  FFF1DD4F  EC45              mov.l   [r4], r5
  FFF1DD51  C353              mov.b   r3, [r5]
loc_FFF1DD53:
  ; XREF IN: 0xFFF1DCA6(Code_Near_Jump)
  FFF1DD53  02                rts
