; ============================================================================
; Function: sub_FFF5FAC8
; Address:  0xFFF5FAC8 - 0xFFF5FB2F (size=103 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF5CF3A (sub_FFF5CF0D) [Code_Near_Call]
;   <- 0xFFF5CF8D (sub_FFF5CF5E) [Code_Near_Call]
;   <- 0xFFF62846 (sub_FFF62817) [Code_Near_Call]
;   <- 0xFFF6E3E9 (sub_FFF6E3C4) [Code_Near_Call]
;   <- 0xFFF6E42D (sub_FFF6E406) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF0068C (sub_FFF0068C) [Code_Near_Call]
;   -> 0xFFF5F9E5 (sub_FFF5F9E5) [Code_Near_Call]
;   -> 0xFFF00650 (sub_FFF00650) [Code_Near_Call]
;   -> 0xFFF0067D (sub_FFF0067D) [Code_Near_Call]
;   -> 0xFFF0069B (sub_FFF0069B) [Code_Near_Call]
; ============================================================================

sub_FFF5FAC8:
  ; XREF IN: 0xFFF5CF3A(Code_Near_Call), 0xFFF5CF8D(Code_Near_Call), 0xFFF62846(Code_Near_Call), 0xFFF6E3E9(Code_Near_Call), 0xFFF6E42D(Code_Near_Call)
  FFF5FAC8  6E6A              pushm   r6-r10
  FFF5FACA  6080              sub     #8, sp
  FFF5FACC  6618              mov.l   #1, r8
  FFF5FACE  EF87              mov.l   r8, r7
  FFF5FAD0  EF29              mov.l   r2, r9
  FFF5FAD2  E301              mov.l   r1, 8+var_8[sp]
  FFF5FAD4  5B1A              movu.b  r1, r10
  FFF5FAD6  6626              mov.l   #2, r6
loc_FFF5FAD8:
  ; XREF IN: 0xFFF5FB28(Code_Near_Jump)
  FFF5FAD8  6651              mov.l   #5, r1
  FFF5FADA  05B20BFA          bsr.a   sub_FFF0068C  ; XREF OUT: 0xFFF0068C:sub_FFF0068C
  FFF5FADE  6101              cmp     #0, r1
  FFF5FAE0  2141              bne.b   loc_FFF5FB21  ; XREF OUT: 0xFFF5FB21:loc_FFF5FB21
  FFF5FAE2  EF01              mov.l   sp, r1
  FFF5FAE4  3901FF            bsr.w   sub_FFF5F9E5  ; XREF OUT: 0xFFF5F9E5:sub_FFF5F9E5
  FFF5FAE7  EF16              mov.l   r1, r6
  FFF5FAE9  6651              mov.l   #5, r1
  FFF5FAEB  05650BFA          bsr.a   sub_FFF00650  ; XREF OUT: 0xFFF00650:sub_FFF00650
  FFF5FAEF  6116              cmp     #1, r6
  FFF5FAF1  2116              bne.b   loc_FFF5FB07  ; XREF OUT: 0xFFF5FB07:loc_FFF5FB07
  FFF5FAF3  A80E              mov.l   8+var_4[sp], r6
  FFF5FAF5  6608              mov.l   #0, r8
  FFF5FAF7  755A14            cmp     #14h, r10
  FFF5FAFA  2130              bne.b   loc_FFF5FB2A  ; XREF OUT: 0xFFF5FB2A:loc_FFF5FB2A
  FFF5FAFC  FB42DC2B0000      mov.l   #byte_2BDC, r4  ; XREF OUT: 0x00002BDC:byte_2BDC
  FFF5FB02  F84600            mov.l   #0, [r4]
  FFF5FB05  2E21              bra.b   loc_FFF5FB26  ; XREF OUT: 0xFFF5FB26:loc_FFF5FB26
loc_FFF5FB07:
  ; XREF IN: 0xFFF5FAF1(Code_Near_Jump)
  FFF5FB07  6616              mov.l   #1, r6
  FFF5FB09  6107              cmp     #0, r7
  FFF5FB0B  201F              beq.b   loc_FFF5FB2A  ; XREF OUT: 0xFFF5FB2A:loc_FFF5FB2A
  FFF5FB0D  6612              mov.l   #1, r2
  FFF5FB0F  EF21              mov.l   r2, r1
  FFF5FB11  056C0BFA          bsr.a   sub_FFF0067D  ; XREF OUT: 0xFFF0067D:sub_FFF0067D
  FFF5FB15  FB2EFEFF00        mov.l   #byte_FFFE, r2  ; XREF OUT: 0x0000FFFE:byte_FFFE
  FFF5FB1A  6611              mov.l   #1, r1
  FFF5FB1C  057F0BFA          bsr.a   sub_FFF0069B  ; XREF OUT: 0xFFF0069B:sub_FFF0069B
  FFF5FB20  0E                bra.s   loc_FFF5FB26  ; XREF OUT: 0xFFF5FB26:loc_FFF5FB26
loc_FFF5FB21:
  ; XREF IN: 0xFFF5FAE0(Code_Near_Jump)
  FFF5FB21  6109              cmp     #0, r9
  FFF5FB23  1B                bne.s   loc_FFF5FB26  ; XREF OUT: 0xFFF5FB26:loc_FFF5FB26
  FFF5FB24  6017              sub     #1, r7
loc_FFF5FB26:
  ; XREF IN: 0xFFF5FB05(Code_Near_Jump), 0xFFF5FB20(Code_Near_Jump), 0xFFF5FB23(Code_Near_Jump)
  FFF5FB26  6108              cmp     #0, r8
  FFF5FB28  21B0              bne.b   loc_FFF5FAD8  ; XREF OUT: 0xFFF5FAD8:loc_FFF5FAD8
loc_FFF5FB2A:
  ; XREF IN: 0xFFF5FAFA(Code_Near_Jump), 0xFFF5FB0B(Code_Near_Jump)
  FFF5FB2A  EF61              mov.l   r6, r1
  FFF5FB2C  3F6A07            rtsd    #1Ch, r6-r10
