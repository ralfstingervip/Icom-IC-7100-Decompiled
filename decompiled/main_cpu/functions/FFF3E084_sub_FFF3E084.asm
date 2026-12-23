; ============================================================================
; Function: sub_FFF3E084
; Address:  0xFFF3E084 - 0xFFF3E140 (size=188 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF3DC7B (sub_FFF3DC73) [Code_Near_Jump]
;   <- 0xFFF3DC86 (sub_FFF3DC7E) [Code_Near_Jump]
;   <- 0xFFF3E05D (sub_FFF3DFF7) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF40486 (sub_FFF40486) [Code_Near_Call]
;   -> 0xFFF02812 (sub_FFF02812) [Code_Near_Call]
; ============================================================================

sub_FFF3E084:
  ; XREF IN: 0xFFF3DC7B(Code_Near_Jump), 0xFFF3DC86(Code_Near_Jump), 0xFFF3E05D(Code_Near_Call)
  FFF3E084  6E6B              pushm   r6-r11
  FFF3E086  EF18              mov.l   r1, r8
  FFF3E088  FB1A0078          mov.l   #7800h, r1
  FFF3E08C  EF27              mov.l   r2, r7
  FFF3E08E  EF3B              mov.l   r3, r11
  FFF3E090  EF4A              mov.l   r4, r10
  FFF3E092  05F42300          bsr.a   sub_FFF40486  ; XREF OUT: 0xFFF40486:sub_FFF40486
  FFF3E096  FB6E11C008        mov.l   #byte_8C011, r6  ; XREF OUT: 0x0008C011:byte_8C011
  FFF3E09B  6609              mov.l   #0, r9
loc_FFF3E09D:
  ; XREF IN: 0xFFF3E0AC(Code_Near_Jump)
  FFF3E09D  F56640            btst    #6, 40h[r6].b
  FFF3E0A0  210E              bne.b   loc_FFF3E0AE  ; XREF OUT: 0xFFF3E0AE:loc_FFF3E0AE
  FFF3E0A2  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF3E0A7  F5507A            btst    #0, 7Ah[r5].b
  FFF3E0AA  2128              bne.b   loc_FFF3E0D2  ; XREF OUT: 0xFFF3E0D2:loc_FFF3E0D2
  FFF3E0AC  2EF1              bra.b   loc_FFF3E09D  ; XREF OUT: 0xFFF3E09D:loc_FFF3E09D
loc_FFF3E0AE:
  ; XREF IN: 0xFFF3E0A0(Code_Near_Jump)
  FFF3E0AE  5B88              movu.b  r8, r8
  FFF3E0B0  F16D20            bclr    #5, 20h[r6].b
  FFF3E0B3  FB1A0078          mov.l   #7800h, r1
  FFF3E0B7  6108              cmp     #0, r8
  FFF3E0B9  1E                bne.s   loc_FFF3E0BF  ; XREF OUT: 0xFFF3E0BF:loc_FFF3E0BF
  FFF3E0BA  FB1E00C000        mov.l   #byte_C000, r1  ; XREF OUT: 0x0000C000:byte_C000
loc_FFF3E0BF:
  ; XREF IN: 0xFFF3E0B9(Code_Near_Jump)
  FFF3E0BF  05C72300          bsr.a   sub_FFF40486  ; XREF OUT: 0xFFF40486:sub_FFF40486
loc_FFF3E0C3:
  ; XREF IN: 0xFFF3E0D0(Code_Near_Jump)
  FFF3E0C3  F56640            btst    #6, 40h[r6].b
  FFF3E0C6  2010              beq.b   loc_FFF3E0D6  ; XREF OUT: 0xFFF3E0D6:loc_FFF3E0D6
  FFF3E0C8  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF3E0CD  F5507A            btst    #0, 7Ah[r5].b
  FFF3E0D0  20F3              beq.b   loc_FFF3E0C3  ; XREF OUT: 0xFFF3E0C3:loc_FFF3E0C3
loc_FFF3E0D2:
  ; XREF IN: 0xFFF3E0AA(Code_Near_Jump)
  FFF3E0D2  6619              mov.l   #1, r9
  FFF3E0D4  2E61              bra.b   loc_FFF3E135  ; XREF OUT: 0xFFF3E135:loc_FFF3E135
loc_FFF3E0D6:
  ; XREF IN: 0xFFF3E0C6(Code_Near_Jump)
  FFF3E0D6  6108              cmp     #0, r8
  FFF3E0D8  200C              beq.b   loc_FFF3E0E4  ; XREF OUT: 0xFFF3E0E4:loc_FFF3E0E4
  FFF3E0DA  6118              cmp     #1, r8
  FFF3E0DC  2012              beq.b   loc_FFF3E0EE  ; XREF OUT: 0xFFF3E0EE:loc_FFF3E0EE
  FFF3E0DE  6128              cmp     #2, r8
  FFF3E0E0  201D              beq.b   loc_FFF3E0FD  ; XREF OUT: 0xFFF3E0FD:loc_FFF3E0FD
  FFF3E0E2  2E53              bra.b   loc_FFF3E135  ; XREF OUT: 0xFFF3E135:loc_FFF3E135
loc_FFF3E0E4:
  ; XREF IN: 0xFFF3E0D8(Code_Near_Jump)
  FFF3E0E4  7541FB            mov.l   #-5, r1
  FFF3E0E7  052B47FC          bsr.a   sub_FFF02812  ; XREF OUT: 0xFFF02812:sub_FFF02812
  FFF3E0EB  6611              mov.l   #1, r1
  FFF3E0ED  0A                bra.s   loc_FFF3E0F7  ; XREF OUT: 0xFFF3E0F7:loc_FFF3E0F7
loc_FFF3E0EE:
  ; XREF IN: 0xFFF3E0DC(Code_Near_Jump)
  FFF3E0EE  7541FB            mov.l   #-5, r1
  FFF3E0F1  052147FC          bsr.a   sub_FFF02812  ; XREF OUT: 0xFFF02812:sub_FFF02812
  FFF3E0F5  6621              mov.l   #2, r1
loc_FFF3E0F7:
  ; XREF IN: 0xFFF3E0ED(Code_Near_Jump)
  FFF3E0F7  051B47FC          bsr.a   sub_FFF02812  ; XREF OUT: 0xFFF02812:sub_FFF02812
  FFF3E0FB  2E33              bra.b   loc_FFF3E12E  ; XREF OUT: 0xFFF3E12E:loc_FFF3E12E
loc_FFF3E0FD:
  ; XREF IN: 0xFFF3E0E0(Code_Near_Jump)
  FFF3E0FD  7541FC            mov.l   #-4, r1
  FFF3E100  051247FC          bsr.a   sub_FFF02812  ; XREF OUT: 0xFFF02812:sub_FFF02812
  FFF3E104  5BB1              movu.b  r11, r1
  FFF3E106  050C47FC          bsr.a   sub_FFF02812  ; XREF OUT: 0xFFF02812:sub_FFF02812
  FFF3E10A  EFA8              mov.l   r10, r8
  FFF3E10C  2E1C              bra.b   loc_FFF3E128  ; XREF OUT: 0xFFF3E128:loc_FFF3E128
loc_FFF3E10E:
  ; XREF IN: 0xFFF3E12C(Code_Near_Jump)
  FFF3E10E  5871              movu.b  [r7], r1
  FFF3E110  7551FB            cmp     #-5, r1
  FFF3E113  290D              blt.b   loc_FFF3E120  ; XREF OUT: 0xFFF3E120:loc_FFF3E120
  FFF3E115  7541FF            mov.l   #-1, r1
  FFF3E118  05FA46FC          bsr.a   sub_FFF02812  ; XREF OUT: 0xFFF02812:sub_FFF02812
  FFF3E11C  5871              movu.b  [r7], r1
  FFF3E11E  64F1              and     #0Fh, r1
loc_FFF3E120:
  ; XREF IN: 0xFFF3E113(Code_Near_Jump)
  FFF3E120  05F246FC          bsr.a   sub_FFF02812  ; XREF OUT: 0xFFF02812:sub_FFF02812
  FFF3E124  6217              add     #1, r7
  FFF3E126  6018              sub     #1, r8
loc_FFF3E128:
  ; XREF IN: 0xFFF3E10C(Code_Near_Jump)
  FFF3E128  5B88              movu.b  r8, r8
  FFF3E12A  6108              cmp     #0, r8
  FFF3E12C  2AE2              bgt.b   loc_FFF3E10E  ; XREF OUT: 0xFFF3E10E:loc_FFF3E10E
loc_FFF3E12E:
  ; XREF IN: 0xFFF3E0FB(Code_Near_Jump)
  FFF3E12E  7541FE            mov.l   #-2, r1
  FFF3E131  05E146FC          bsr.a   sub_FFF02812  ; XREF OUT: 0xFFF02812:sub_FFF02812
loc_FFF3E135:
  ; XREF IN: 0xFFF3E0D4(Code_Near_Jump), 0xFFF3E0E2(Code_Near_Jump)
  FFF3E135  F16220            bset    #2, 20h[r6].b
  FFF3E138  F16520            bset    #5, 20h[r6].b
  FFF3E13B  EF91              mov.l   r9, r1
  FFF3E13D  3F6B06            rtsd    #18h, r6-r11
