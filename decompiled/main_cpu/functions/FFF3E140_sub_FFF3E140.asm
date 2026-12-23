; ============================================================================
; Function: sub_FFF3E140
; Address:  0xFFF3E140 - 0xFFF3E237 (size=247 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF3DDE9 (sub_FFF3DD13) [Code_Near_Call]
;   <- 0xFFF3DE25 (sub_FFF3DDF2) [Code_Near_Call]
;   <- 0xFFF3DE5E (sub_FFF3DE2B) [Code_Near_Call]
;   <- 0xFFF3DE87 (sub_FFF3DEA3) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF40486 (sub_FFF40486) [Code_Near_Call]
;   -> 0xFFF02929 (sub_FFF02929) [Code_Near_Call]
;   -> 0xFFF3E237 (sub_FFF3E237) [Code_Near_Call]
;   -> 0xFFF3E27F (sub_FFF3E27F) [Code_Near_Call]
; ============================================================================

sub_FFF3E140:
  ; XREF IN: 0xFFF3DDE9(Code_Near_Call), 0xFFF3DE25(Code_Near_Call), 0xFFF3DE5E(Code_Near_Call), 0xFFF3DE87(Code_Near_Call)
  FFF3E140  6E6A              pushm   r6-r10
  FFF3E142  FB2E11C008        mov.l   #byte_8C011, r2  ; XREF OUT: 0x0008C011:byte_8C011
  FFF3E147  754199            mov.l   #-67h, r1
  FFF3E14A  F12A20            bclr    #2, 20h[r2].b
  FFF3E14D  05392300          bsr.a   sub_FFF40486  ; XREF OUT: 0xFFF40486:sub_FFF40486
  FFF3E151  6608              mov.l   #0, r8
  FFF3E153  EF86              mov.l   r8, r6
  FFF3E155  FB9284D90000      mov.l   #byte_D984, r9  ; XREF OUT: 0x0000D984:byte_D984
  FFF3E15B  FBA284D90000      mov.l   #byte_D984, r10  ; XREF OUT: 0x0000D984:byte_D984
loc_FFF3E161:
  ; XREF IN: 0xFFF3E229(Code_Near_Jump)
  FFF3E161  6218              add     #1, r8
  FFF3E163  6106              cmp     #0, r6
  FFF3E165  3BC700            bne.w   loc_FFF3E22C  ; XREF OUT: 0xFFF3E22C:loc_FFF3E22C
  FFF3E168  FB4E007008        mov.l   #ICU_IR_BASE, r4  ; XREF OUT: 0x00087000:ICU_IR_BASE
loc_FFF3E16D:
  ; XREF IN: 0xFFF3E173(Code_Near_Jump)
  FFF3E16D  F5407A            btst    #0, 7Ah[r4].b
  FFF3E170  FCDB52            scgeu.l r5
  FFF3E173  20FA              beq.b   loc_FFF3E16D  ; XREF OUT: 0xFFF3E16D:loc_FFF3E16D
  FFF3E175  05B447FC          bsr.a   sub_FFF02929  ; XREF OUT: 0xFFF02929:sub_FFF02929
  FFF3E179  EF17              mov.l   r1, r7
  FFF3E17B  6631              mov.l   #3, r1
  FFF3E17D  05092300          bsr.a   sub_FFF40486  ; XREF OUT: 0xFFF40486:sub_FFF40486
  FFF3E181  7557FC            cmp     #-4, r7
  FFF3E184  2013              beq.b   loc_FFF3E197  ; XREF OUT: 0xFFF3E197:loc_FFF3E197
  FFF3E186  7557FD            cmp     #-3, r7
  FFF3E189  200E              beq.b   loc_FFF3E197  ; XREF OUT: 0xFFF3E197:loc_FFF3E197
  FFF3E18B  7557FE            cmp     #-2, r7
  FFF3E18E  2019              beq.b   loc_FFF3E1A7  ; XREF OUT: 0xFFF3E1A7:loc_FFF3E1A7
  FFF3E190  7557FF            cmp     #-1, r7
  FFF3E193  2042              beq.b   loc_FFF3E1D5  ; XREF OUT: 0xFFF3E1D5:loc_FFF3E1D5
  FFF3E195  2E54              bra.b   loc_FFF3E1E9  ; XREF OUT: 0xFFF3E1E9:loc_FFF3E1E9
loc_FFF3E197:
  ; XREF IN: 0xFFF3E184(Code_Near_Jump), 0xFFF3E189(Code_Near_Jump)
  FFF3E197  7557FC            cmp     #-4, r7
  FFF3E19A  FCD0A1            scne.b  [r10]
  FFF3E19D  F9A40100          mov.b   #0, 1[r10]
  FFF3E1A1  F9A43E01          mov.b   #1, 3Eh[r10]
  FFF3E1A5  2E7D              bra.b   loc_FFF3E222  ; XREF OUT: 0xFFF3E222:loc_FFF3E222
loc_FFF3E1A7:
  ; XREF IN: 0xFFF3E18E(Code_Near_Jump)
  FFF3E1A7  58A4              movu.b  [r10], r4
  FFF3E1A9  59A53E            movu.b  3Eh[r10], r5
  FFF3E1AC  6104              cmp     #0, r4
  FFF3E1AE  2112              bne.b   loc_FFF3E1C0  ; XREF OUT: 0xFFF3E1C0:loc_FFF3E1C0
  FFF3E1B0  6135              cmp     #3, r5
  FFF3E1B2  231B              bltu.b  loc_FFF3E1CD  ; XREF OUT: 0xFFF3E1CD:loc_FFF3E1CD
  FFF3E1B4  59A501            movu.b  1[r10], r5
  FFF3E1B7  6105              cmp     #0, r5
  FFF3E1B9  2114              bne.b   loc_FFF3E1CD  ; XREF OUT: 0xFFF3E1CD:loc_FFF3E1CD
  FFF3E1BB  397C00            bsr.w   sub_FFF3E237  ; XREF OUT: 0xFFF3E237:sub_FFF3E237
  FFF3E1BE  2E0F              bra.b   loc_FFF3E1CD  ; XREF OUT: 0xFFF3E1CD:loc_FFF3E1CD
loc_FFF3E1C0:
  ; XREF IN: 0xFFF3E1AE(Code_Near_Jump)
  FFF3E1C0  6125              cmp     #2, r5
  FFF3E1C2  230B              bltu.b  loc_FFF3E1CD  ; XREF OUT: 0xFFF3E1CD:loc_FFF3E1CD
  FFF3E1C4  59A501            movu.b  1[r10], r5
  FFF3E1C7  6105              cmp     #0, r5
  FFF3E1C9  1C                bne.s   loc_FFF3E1CD  ; XREF OUT: 0xFFF3E1CD:loc_FFF3E1CD
  FFF3E1CA  39B500            bsr.w   sub_FFF3E27F  ; XREF OUT: 0xFFF3E27F:sub_FFF3E27F
loc_FFF3E1CD:
  ; XREF IN: 0xFFF3E1B2(Code_Near_Jump), 0xFFF3E1B9(Code_Near_Jump), 0xFFF3E1BE(Code_Near_Jump), 0xFFF3E1C2(Code_Near_Jump), 0xFFF3E1C9(Code_Near_Jump)
  FFF3E1CD  6616              mov.l   #1, r6
  FFF3E1CF  F9A43E00          mov.b   #0, 3Eh[r10]
  FFF3E1D3  2E4F              bra.b   loc_FFF3E222  ; XREF OUT: 0xFFF3E222:loc_FFF3E222
loc_FFF3E1D5:
  ; XREF IN: 0xFFF3E193(Code_Near_Jump)
  FFF3E1D5  59A53E            movu.b  3Eh[r10], r5
  FFF3E1D8  6105              cmp     #0, r5
  FFF3E1DA  2048              beq.b   loc_FFF3E222  ; XREF OUT: 0xFFF3E222:loc_FFF3E222
  FFF3E1DC  59A501            movu.b  1[r10], r5
  FFF3E1DF  6115              cmp     #1, r5
  FFF3E1E1  203B              beq.b   loc_FFF3E21C  ; XREF OUT: 0xFFF3E21C:loc_FFF3E21C
  FFF3E1E3  F9A40101          mov.b   #1, 1[r10]
  FFF3E1E7  2E3B              bra.b   loc_FFF3E222  ; XREF OUT: 0xFFF3E222:loc_FFF3E222
loc_FFF3E1E9:
  ; XREF IN: 0xFFF3E195(Code_Near_Jump)
  FFF3E1E9  59A33E            movu.b  3Eh[r10], r3
  FFF3E1EC  6103              cmp     #0, r3
  FFF3E1EE  2034              beq.b   loc_FFF3E222  ; XREF OUT: 0xFFF3E222:loc_FFF3E222
  FFF3E1F0  6213              add     #1, r3
  FFF3E1F2  5B33              movu.b  r3, r3
  FFF3E1F4  C7A33E            mov.b   r3, 3Eh[r10]
  FFF3E1F7  75533D            cmp     #3Dh, r3 ; '='
  FFF3E1FA  2422              bgtu.b  loc_FFF3E21C  ; XREF OUT: 0xFFF3E21C:loc_FFF3E21C
  FFF3E1FC  59A501            movu.b  1[r10], r5
  FFF3E1FF  6115              cmp     #1, r5
  FFF3E201  2117              bne.b   loc_FFF3E218  ; XREF OUT: 0xFFF3E218:loc_FFF3E218
  FFF3E203  61B7              cmp     #0Bh, r7
  FFF3E205  2917              blt.b   loc_FFF3E21C  ; XREF OUT: 0xFFF3E21C:loc_FFF3E21C
  FFF3E207  61F7              cmp     #0Fh, r7
  FFF3E209  2A13              bgt.b   loc_FFF3E21C  ; XREF OUT: 0xFFF3E21C:loc_FFF3E21C
  FFF3E20B  7275F000          add     #0F0h, r7, r5
  FFF3E20F  FE0395            mov.b   r5, [r3, r9]
  FFF3E212  F9A40100          mov.b   #0, 1[r10]
  FFF3E216  2E0C              bra.b   loc_FFF3E222  ; XREF OUT: 0xFFF3E222:loc_FFF3E222
loc_FFF3E218:
  ; XREF IN: 0xFFF3E201(Code_Near_Jump)
  FFF3E218  FE0397            mov.b   r7, [r3, r9]
  FFF3E21B  0F                bra.s   loc_FFF3E222  ; XREF OUT: 0xFFF3E222:loc_FFF3E222
loc_FFF3E21C:
  ; XREF IN: 0xFFF3E1E1(Code_Near_Jump), 0xFFF3E1FA(Code_Near_Jump), 0xFFF3E205(Code_Near_Jump), 0xFFF3E209(Code_Near_Jump)
  FFF3E21C  F9A43E00          mov.b   #0, 3Eh[r10]
  FFF3E220  6616              mov.l   #1, r6
loc_FFF3E222:
  ; XREF IN: 0xFFF3E1A5(Code_Near_Jump), 0xFFF3E1D3(Code_Near_Jump), 0xFFF3E1DA(Code_Near_Jump), 0xFFF3E1E7(Code_Near_Jump), 0xFFF3E1EE(Code_Near_Jump), 0xFFF3E216(Code_Near_Jump), 0xFFF3E21B(Code_Near_Jump)
  FFF3E222  5B88              movu.b  r8, r8
  FFF3E224  75587A            cmp     #7Ah, r8 ; 'z'
  FFF3E227  2205              bgeu.b  loc_FFF3E22C  ; XREF OUT: 0xFFF3E22C:loc_FFF3E22C
  FFF3E229  3838FF            bra.w   loc_FFF3E161  ; XREF OUT: 0xFFF3E161:loc_FFF3E161
loc_FFF3E22C:
  ; XREF IN: 0xFFF3E165(Code_Near_Jump), 0xFFF3E227(Code_Near_Jump)
  FFF3E22C  FB2E11C008        mov.l   #byte_8C011, r2  ; XREF OUT: 0x0008C011:byte_8C011
  FFF3E231  F12220            bset    #2, 20h[r2].b
  FFF3E234  3F6A05            rtsd    #14h, r6-r10
