; ============================================================================
; Function: sub_FFF22A0E
; Address:  0xFFF22A0E - 0xFFF22AB1 (size=163 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF22717 (sub_FFF226FA) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF22B64 (sub_FFF22B64) [Code_Near_Call]
;   -> 0xFFF22B0B (sub_FFF22B0B) [Code_Near_Call]
;   -> 0xFFF1A9E2 (sub_FFF1A9E2) [Code_Near_Call]
;   -> 0xFFF1AA71 (sub_FFF1AA71) [Code_Near_Call]
;   -> 0xFFF22AE5 (sub_FFF22AE5) [Code_Near_Call]
;   -> 0xFFF22AB1 (sub_FFF22AB1) [Code_Near_Call]
;   -> 0xFFF22ACD (sub_FFF22ACD) [Code_Near_Call]
; ============================================================================

sub_FFF22A0E:
  ; XREF IN: 0xFFF22717(Code_Near_Call)
  FFF22A0E  6E67              pushm   r6-r7
  FFF22A10  6080              sub     #8, sp
  FFF22A12  5B16              movu.b  r1, r6
  FFF22A14  FBF215AB0000      mov.l   #byte_AB15, r15  ; XREF OUT: 0x0000AB15:byte_AB15
  FFF22A1A  FB4216AB0000      mov.l   #byte_AB16, r4  ; XREF OUT: 0x0000AB16:byte_AB16
  FFF22A20  FB5203D60000      mov.l   #byte_D603, r5  ; XREF OUT: 0x0000D603:byte_D603
  FFF22A26  F8F408            mov.b   #8, [r15]
  FFF22A29  F84403            mov.b   #3, [r4]
  FFF22A2C  6607              mov.l   #0, r7
  FFF22A2E  F5560B            btst    #6, 0Bh[r5].b
  FFF22A31  FCDB52            scgeu.l r5
  FFF22A34  61A6              cmp     #0Ah, r6
  FFF22A36  2827              bge.b   loc_FFF22A5D  ; XREF OUT: 0xFFF22A5D:loc_FFF22A5D
  FFF22A38  6105              cmp     #0, r5
  FFF22A3A  1C                bne.s   loc_FFF22A3E  ; XREF OUT: 0xFFF22A3E:loc_FFF22A3E
  FFF22A3B  392901            bsr.w   sub_FFF22B64  ; XREF OUT: 0xFFF22B64:sub_FFF22B64
loc_FFF22A3E:
  ; XREF IN: 0xFFF22A3A(Code_Near_Jump)
  FFF22A3E  FB1203D60000      mov.l   #byte_D603, r1  ; XREF OUT: 0x0000D603:byte_D603
  FFF22A44  B295              movu.b  0Ah[r1], r5
  FFF22A46  FBF215AB0000      mov.l   #byte_AB15, r15  ; XREF OUT: 0x0000AB15:byte_AB15
  FFF22A4C  6215              add     #1, r5
  FFF22A4E  5B53              movu.b  r5, r3
  FFF22A50  44F3              cmp     [r15], r3
  FFF22A52  2A04              bgt.b   loc_FFF22A56  ; XREF OUT: 0xFFF22A56:loc_FFF22A56
  FFF22A54  8293              mov.b   r3, 0Ah[r1]
loc_FFF22A56:
  ; XREF IN: 0xFFF22A52(Code_Near_Jump)
  FFF22A56  EF61              mov.l   r6, r1
  FFF22A58  39B300            bsr.w   sub_FFF22B0B  ; XREF OUT: 0xFFF22B0B:sub_FFF22B0B
  FFF22A5B  2E46              bra.b   loc_FFF22AA1  ; XREF OUT: 0xFFF22AA1:loc_FFF22AA1
loc_FFF22A5D:
  ; XREF IN: 0xFFF22A36(Code_Near_Jump)
  FFF22A5D  6105              cmp     #0, r5
  FFF22A5F  2138              bne.b   loc_FFF22A97  ; XREF OUT: 0xFFF22A97:loc_FFF22A97
  FFF22A61  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF22A67  F457              btst    #7, [r5].b
  FFF22A69  2141              bne.b   loc_FFF22AAA  ; XREF OUT: 0xFFF22AAA:loc_FFF22AAA
  FFF22A6B  39F900            bsr.w   sub_FFF22B64  ; XREF OUT: 0xFFF22B64:sub_FFF22B64
  FFF22A6E  FB424C080000      mov.l   #byte_84C, r4  ; XREF OUT: 0x0000084C:byte_84C
  FFF22A74  EC45              mov.l   [r4], r5
  FFF22A76  EF01              mov.l   sp, r1
  FFF22A78  FD7C9540420F      divu    #0F4240h, r5
  FFF22A7E  5F52              movu.w  r5, r2
  FFF22A80  05627FFF          bsr.a   sub_FFF1A9E2  ; XREF OUT: 0xFFF1A9E2:sub_FFF1A9E2
  FFF22A84  EF02              mov.l   sp, r2
  FFF22A86  710104            add     #8+var_4, sp, r1
  FFF22A89  6623              mov.l   #2, r3
  FFF22A8B  05E67FFF          bsr.a   sub_FFF1AA71  ; XREF OUT: 0xFFF1AA71:sub_FFF1AA71
  FFF22A8F  710104            add     #8+var_4, sp, r1
  FFF22A92  395300            bsr.w   sub_FFF22AE5  ; XREF OUT: 0xFFF22AE5:sub_FFF22AE5
  FFF22A95  2E0C              bra.b   loc_FFF22AA1  ; XREF OUT: 0xFFF22AA1:loc_FFF22AA1
loc_FFF22A97:
  ; XREF IN: 0xFFF22A5F(Code_Near_Jump)
  FFF22A97  391A00            bsr.w   sub_FFF22AB1  ; XREF OUT: 0xFFF22AB1:sub_FFF22AB1
  FFF22A9A  6101              cmp     #0, r1
  FFF22A9C  210E              bne.b   loc_FFF22AAA  ; XREF OUT: 0xFFF22AAA:loc_FFF22AAA
  FFF22A9E  392F00            bsr.w   sub_FFF22ACD  ; XREF OUT: 0xFFF22ACD:sub_FFF22ACD
loc_FFF22AA1:
  ; XREF IN: 0xFFF22A5B(Code_Near_Jump), 0xFFF22A95(Code_Near_Jump)
  FFF22AA1  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF22AA7  F054              bset    #4, [r5].b
  FFF22AA9  0B                bra.s   loc_FFF22AAC  ; XREF OUT: 0xFFF22AAC:loc_FFF22AAC
loc_FFF22AAA:
  ; XREF IN: 0xFFF22A69(Code_Near_Jump), 0xFFF22A9C(Code_Near_Jump)
  FFF22AAA  6617              mov.l   #1, r7
loc_FFF22AAC:
  ; XREF IN: 0xFFF22AA9(Code_Near_Jump)
  FFF22AAC  EF71              mov.l   r7, r1
  FFF22AAE  3F6704            rtsd    #10h, r6-r7
