; ============================================================================
; Function: sub_FFF70EF6
; Address:  0xFFF70EF6 - 0xFFF70FAF (size=185 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF716C8 (sub_FFF716AC) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF704D3 (sub_FFF704D3) [Code_Near_Call]
;   -> 0xFFF70B3A (sub_FFF70B3A) [Code_Near_Call]
;   -> 0xFFF70974 (sub_FFF70974) [Code_Near_Call]
;   -> 0xFFF71164 (sub_FFF71164) [Code_Near_Call]
;   -> 0xFFF70973 (sub_FFF70973) [Code_Near_Call]
;   -> 0xFFF703EC (sub_FFF703EC) [Code_Near_Call]
;   -> 0xFFF70245 (sub_FFF70245) [Code_Near_Call]
; ============================================================================

sub_FFF70EF6:
  ; XREF IN: 0xFFF716C8(Code_Near_Call)
  FFF70EF6  7EA6              push.l  r6
  FFF70EF8  5B16              movu.b  r1, r6
  FFF70EFA  FB4E000008        mov.l   #SYSTEM_BASE, r4  ; XREF OUT: 0x00080000:SYSTEM_BASE
  FFF70EFF  A94D              mov.l   14h[r4], r5
  FFF70F01  7BF5              bclr    #1Fh, r5
  FFF70F03  A14D              mov.l   r5, 14h[r4]
  FFF70F05  FB5E408208        mov.l   #SCI0_BASE, r5  ; XREF OUT: 0x00088240:SCI0_BASE
  FFF70F0A  3C5200            mov.b   #0, 2[r5]
  FFF70F0D  F85480            mov.b   #-80h, [r5]
  FFF70F10  3C5672            mov.b   #72h, 6[r5] ; 'r'
  FFF70F13  F55504            btst    #5, 4[r5].b
  FFF70F16  11                beq.s   loc_FFF70F1F  ; XREF OUT: 0xFFF70F1F:loc_FFF70F1F
  FFF70F17  F15D04            bclr    #5, 4[r5].b
loc_FFF70F1A:
  ; XREF IN: 0xFFF70F1D(Code_Near_Jump)
  FFF70F1A  F55504            btst    #5, 4[r5].b
  FFF70F1D  21FD              bne.b   loc_FFF70F1A  ; XREF OUT: 0xFFF70F1A:loc_FFF70F1A
loc_FFF70F1F:
  ; XREF IN: 0xFFF70F16(Code_Near_Jump)
  FFF70F1F  F55404            btst    #4, 4[r5].b
  FFF70F22  11                beq.s   loc_FFF70F2B  ; XREF OUT: 0xFFF70F2B:loc_FFF70F2B
  FFF70F23  F15C04            bclr    #4, 4[r5].b
loc_FFF70F26:
  ; XREF IN: 0xFFF70F29(Code_Near_Jump)
  FFF70F26  F55404            btst    #4, 4[r5].b
  FFF70F29  21FD              bne.b   loc_FFF70F26  ; XREF OUT: 0xFFF70F26:loc_FFF70F26
loc_FFF70F2B:
  ; XREF IN: 0xFFF70F22(Code_Near_Jump)
  FFF70F2B  F55304            btst    #3, 4[r5].b
  FFF70F2E  11                beq.s   loc_FFF70F37  ; XREF OUT: 0xFFF70F37:loc_FFF70F37
  FFF70F2F  F15B04            bclr    #3, 4[r5].b
loc_FFF70F32:
  ; XREF IN: 0xFFF70F35(Code_Near_Jump)
  FFF70F32  F55304            btst    #3, 4[r5].b
  FFF70F35  21FD              bne.b   loc_FFF70F32  ; XREF OUT: 0xFFF70F32:loc_FFF70F32
loc_FFF70F37:
  ; XREF IN: 0xFFF70F2E(Code_Near_Jump)
  FFF70F37  3C5700            mov.b   #0, 7[r5]
  FFF70F3A  3C510F            mov.b   #0Fh, 1[r5]
  FFF70F3D  FB5E02C008        mov.l   #byte_8C002, r5  ; XREF OUT: 0x0008C002:byte_8C002
  FFF70F42  F15320            bset    #3, 20h[r5].b
  FFF70F45  754110            mov.l   #10h, r1
  FFF70F48  058BF5FF          bsr.a   sub_FFF704D3  ; XREF OUT: 0xFFF704D3:sub_FFF704D3
  FFF70F4C  FB5E02C008        mov.l   #byte_8C002, r5  ; XREF OUT: 0x0008C002:byte_8C002
  FFF70F51  EF61              mov.l   r6, r1
  FFF70F53  F15B20            bclr    #3, 20h[r5].b
  FFF70F56  05E4FBFF          bsr.a   sub_FFF70B3A  ; XREF OUT: 0xFFF70B3A:sub_FFF70B3A
  FFF70F5A  6101              cmp     #0, r1
  FFF70F5C  2815              bge.b   loc_FFF70F71  ; XREF OUT: 0xFFF70F71:loc_FFF70F71
  FFF70F5E  EF61              mov.l   r6, r1
  FFF70F60  0514FAFF          bsr.a   sub_FFF70974  ; XREF OUT: 0xFFF70974:sub_FFF70974
  FFF70F64  711600            add     #0, r1, r6
  FFF70F67  280A              bge.b   loc_FFF70F71  ; XREF OUT: 0xFFF70F71:loc_FFF70F71
  FFF70F69  FB1200E840C0      mov.l   #-3FBF1800h, r1
  FFF70F6F  2E32              bra.b   loc_FFF70FA1  ; XREF OUT: 0xFFF70FA1:loc_FFF70FA1
loc_FFF70F71:
  ; XREF IN: 0xFFF70F5C(Code_Near_Jump), 0xFFF70F67(Code_Near_Jump)
  FFF70F71  39F301            bsr.w   sub_FFF71164  ; XREF OUT: 0xFFF71164:sub_FFF71164
  FFF70F74  EF16              mov.l   r1, r6
  FFF70F76  6101              cmp     #0, r1
  FFF70F78  280A              bge.b   loc_FFF70F82  ; XREF OUT: 0xFFF70F82:loc_FFF70F82
  FFF70F7A  FB1200F140C0      mov.l   #-3FBF0F00h, r1
  FFF70F80  2E21              bra.b   loc_FFF70FA1  ; XREF OUT: 0xFFF70FA1:loc_FFF70FA1
loc_FFF70F82:
  ; XREF IN: 0xFFF70F78(Code_Near_Jump)
  FFF70F82  6611              mov.l   #1, r1
  FFF70F84  05EFF9FF          bsr.a   sub_FFF70973  ; XREF OUT: 0xFFF70973:sub_FFF70973
  FFF70F88  EF12              mov.l   r1, r2
  FFF70F8A  754440            mov.l   #40h, r4 ; '@'
  FFF70F8D  6613              mov.l   #1, r3
  FFF70F8F  75417B            mov.l   #7Bh, r1 ; '{'
  FFF70F92  055AF4FF          bsr.a   sub_FFF703EC  ; XREF OUT: 0xFFF703EC:sub_FFF703EC
  FFF70F96  711600            add     #0, r1, r6
  FFF70F99  2811              bge.b   loc_FFF70FAA  ; XREF OUT: 0xFFF70FAA:loc_FFF70FAA
  FFF70F9B  FB1200FD40C0      mov.l   #-3FBF0300h, r1
loc_FFF70FA1:
  ; XREF IN: 0xFFF70F6F(Code_Near_Jump), 0xFFF70F80(Code_Near_Jump)
  FFF70FA1  05A4F2FF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF70FA5  EF61              mov.l   r6, r1
  FFF70FA7  3F6601            rtsd    #4, r6-r6
loc_FFF70FAA:
  ; XREF IN: 0xFFF70F99(Code_Near_Jump)
  FFF70FAA  6601              mov.l   #0, r1
  FFF70FAC  3F6601            rtsd    #4, r6-r6
