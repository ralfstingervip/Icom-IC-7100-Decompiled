; ============================================================================
; Function: sub_FFF4C771
; Address:  0xFFF4C771 - 0xFFF4C817 (size=166 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4C65D (sub_FFF4C65B) [Code_Near_Jump]
;   <- 0xFFF4C706 (sub_FFF4C6B3) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF4D196 (sub_FFF4D196) [Code_Near_Call]
;   -> 0xFFF4D1C9 (sub_FFF4D1C9) [Code_Near_Call]
;   -> 0xFFF4D1CF (sub_FFF4D1CF) [Code_Near_Call]
;   -> 0xFFF4D1D5 (sub_FFF4D1D5) [Code_Near_Call]
; ============================================================================

sub_FFF4C771:
  ; XREF IN: 0xFFF4C65D(Code_Near_Jump), 0xFFF4C706(Code_Near_Call)
  FFF4C771  6E6C              pushm   r6-r12
  FFF4C773  FBF2263B0000      mov.l   #byte_3B26, r15  ; XREF OUT: 0x00003B26:byte_3B26
  FFF4C779  5CF4              movu.w  [r15], r4
  FFF4C77B  6104              cmp     #0, r4
  FFF4C77D  2120              bne.b   loc_FFF4C79D  ; XREF OUT: 0xFFF4C79D:loc_FFF4C79D
  FFF4C77F  FB12BD3A0000      mov.l   #byte_3ABD, r1  ; XREF OUT: 0x00003ABD:byte_3ABD
  FFF4C785  754340            mov.l   #40h, r3 ; '@'
  FFF4C788  754220            mov.l   #20h, r2 ; ' '
  FFF4C78B  7F88              sstr.b
  FFF4C78D  754320            mov.l   #20h, r3 ; ' '
  FFF4C790  FB12FD3A0000      mov.l   #byte_3AFD, r1  ; XREF OUT: 0x00003AFD:byte_3AFD
  FFF4C796  EF32              mov.l   r3, r2
  FFF4C798  7F88              sstr.b
  FFF4C79A  3F6C07            rtsd    #1Ch, r6-r12
loc_FFF4C79D:
  ; XREF IN: 0xFFF4C77D(Code_Near_Jump)
  FFF4C79D  EF15              mov.l   r1, r5
  FFF4C79F  6435              and     #3, r5
  FFF4C7A1  FF0B51            sub     r5, r1, r11
  FFF4C7A4  664C              mov.l   #4, r12
  FFF4C7A6  FB621D3B0000      mov.l   #byte_3B1D, r6  ; XREF OUT: 0x00003B1D:byte_3B1D
  FFF4C7AC  FB82B93A0000      mov.l   #byte_3AB9, r8  ; XREF OUT: 0x00003AB9:byte_3AB9
  FFF4C7B2  FB92FD3A0000      mov.l   #byte_3AFD, r9  ; XREF OUT: 0x00003AFD:byte_3AFD
  FFF4C7B8  FB72BD3A0000      mov.l   #byte_3ABD, r7  ; XREF OUT: 0x00003ABD:byte_3ABD
loc_FFF4C7BE:
  ; XREF IN: 0xFFF4C812(Code_Near_Jump)
  FFF4C7BE  5BBB              movu.b  r11, r11
  FFF4C7C0  FBF2263B0000      mov.l   #byte_3B26, r15  ; XREF OUT: 0x00003B26:byte_3B26
  FFF4C7C6  06C4FB            cmp     [r15].uw, r11
  FFF4C7C9  2826              bge.b   loc_FFF4C7EF  ; XREF OUT: 0xFFF4C7EF:loc_FFF4C7EF
  FFF4C7CB  EFB1              mov.l   r11, r1
  FFF4C7CD  05C90900          bsr.a   sub_FFF4D196  ; XREF OUT: 0xFFF4D196:sub_FFF4D196
  FFF4C7D1  EF1A              mov.l   r1, r10
  FFF4C7D3  C38B              mov.b   r11, [r8]
  FFF4C7D5  EF71              mov.l   r7, r1
  FFF4C7D7  EFA2              mov.l   r10, r2
  FFF4C7D9  05F00900          bsr.a   sub_FFF4D1C9  ; XREF OUT: 0xFFF4D1C9:sub_FFF4D1C9
  FFF4C7DD  EF91              mov.l   r9, r1
  FFF4C7DF  EFA2              mov.l   r10, r2
  FFF4C7E1  05EE0900          bsr.a   sub_FFF4D1CF  ; XREF OUT: 0xFFF4D1CF:sub_FFF4D1CF
  FFF4C7E5  EFA1              mov.l   r10, r1
  FFF4C7E7  05EE0900          bsr.a   sub_FFF4D1D5  ; XREF OUT: 0xFFF4D1D5:sub_FFF4D1D5
  FFF4C7EB  C361              mov.b   r1, [r6]
  FFF4C7ED  2E18              bra.b   loc_FFF4C805  ; XREF OUT: 0xFFF4C805:loc_FFF4C805
loc_FFF4C7EF:
  ; XREF IN: 0xFFF4C7C9(Code_Near_Jump)
  FFF4C7EF  F884FF            mov.b   #-1, [r8]
  FFF4C7F2  EF71              mov.l   r7, r1
  FFF4C7F4  754310            mov.l   #10h, r3
  FFF4C7F7  754220            mov.l   #20h, r2 ; ' '
  FFF4C7FA  7F88              sstr.b
  FFF4C7FC  EF91              mov.l   r9, r1
  FFF4C7FE  6683              mov.l   #8, r3
  FFF4C800  754220            mov.l   #20h, r2 ; ' '
  FFF4C803  7F88              sstr.b
loc_FFF4C805:
  ; XREF IN: 0xFFF4C7ED(Code_Near_Jump)
  FFF4C805  621B              add     #1, r11
  FFF4C807  717710            add     #10h, r7, r7
  FFF4C80A  6289              add     #8, r9
  FFF4C80C  6218              add     #1, r8
  FFF4C80E  6216              add     #1, r6
  FFF4C810  601C              sub     #1, r12
  FFF4C812  21AC              bne.b   loc_FFF4C7BE  ; XREF OUT: 0xFFF4C7BE:loc_FFF4C7BE
  FFF4C814  3F6C07            rtsd    #1Ch, r6-r12
