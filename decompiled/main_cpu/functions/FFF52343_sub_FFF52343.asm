; ============================================================================
; Function: sub_FFF52343
; Address:  0xFFF52343 - 0xFFF523B2 (size=111 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5250D (sub_FFF52433) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF59A61 (sub_FFF59A61) [Code_Near_Call]
;   -> 0xFFF59A6F (sub_FFF59A6F) [Code_Near_Call]
;   -> 0xFFF1AA89 (sub_FFF1AA89) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF1AAA0 (sub_FFF1AAA0) [Code_Near_Call]
; ============================================================================

sub_FFF52343:
  ; XREF IN: 0xFFF5250D(Code_Near_Call)
  FFF52343  6E6B              pushm   r6-r11
  FFF52345  6040              sub     #4, sp
  FFF52347  E301              mov.l   r1, 4+var_4[sp]
  FFF52349  EF2B              mov.l   r2, r11
  FFF5234B  05167700          bsr.a   sub_FFF59A61  ; XREF OUT: 0xFFF59A61:sub_FFF59A61
  FFF5234F  EF1A              mov.l   r1, r10
  FFF52351  051E7700          bsr.a   sub_FFF59A6F  ; XREF OUT: 0xFFF59A6F:sub_FFF59A6F
  FFF52355  FB52B40D0000      mov.l   #byte_DB4, r5  ; XREF OUT: 0x00000DB4:byte_DB4
  FFF5235B  EC57              mov.l   [r5], r7
  FFF5235D  EF19              mov.l   r1, r9
  FFF5235F  621A              add     #1, r10
  FFF52361  FB8A8403          mov.l   #384h, r8
loc_FFF52365:
  ; XREF IN: 0xFFF523AD(Code_Near_Jump)
  FFF52365  5C76              movu.w  [r7], r6
  FFF52367  76068403          cmp     #384h, r6
  FFF5236B  2244              bgeu.b  loc_FFF523AF  ; XREF OUT: 0xFFF523AF:loc_FFF523AF
  FFF5236D  EF91              mov.l   r9, r1
  FFF5236F  EF62              mov.l   r6, r2
  FFF52371  051887FC          bsr.a   sub_FFF1AA89  ; XREF OUT: 0xFFF1AA89:sub_FFF1AA89
  FFF52375  6101              cmp     #0, r1
  FFF52377  2132              bne.b   loc_FFF523A9  ; XREF OUT: 0xFFF523A9:loc_FFF523A9
  FFF52379  EF65              mov.l   r6, r5
  FFF5237B  6375              mul     #7, r5
  FFF5237D  FF21A5            add     r10, r5, r1
  FFF52380  6643              mov.l   #4, r3
  FFF52382  EF02              mov.l   sp, r2
  FFF52384  05779202          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF52388  6101              cmp     #0, r1
  FFF5238A  211F              bne.b   loc_FFF523A9  ; XREF OUT: 0xFFF523A9:loc_FFF523A9
  FFF5238C  FB12EDEA0000      mov.l   #byte_EAED, r1  ; XREF OUT: 0x0000EAED:byte_EAED
  FFF52392  EF62              mov.l   r6, r2
  FFF52394  05F586FC          bsr.a   sub_FFF1AA89  ; XREF OUT: 0xFFF1AA89:sub_FFF1AA89
  FFF52398  EF13              mov.l   r1, r3
  FFF5239A  5FB2              movu.w  r11, r2
  FFF5239C  FB12D3CE0000      mov.l   #byte_CED3, r1  ; XREF OUT: 0x0000CED3:byte_CED3
  FFF523A2  05FE86FC          bsr.a   sub_FFF1AAA0  ; XREF OUT: 0xFFF1AAA0:sub_FFF1AAA0
  FFF523A6  3F6B07            rtsd    #1Ch, r6-r11
loc_FFF523A9:
  ; XREF IN: 0xFFF52377(Code_Near_Jump), 0xFFF5238A(Code_Near_Jump)
  FFF523A9  6227              add     #2, r7
  FFF523AB  6018              sub     #1, r8
  FFF523AD  21B8              bne.b   loc_FFF52365  ; XREF OUT: 0xFFF52365:loc_FFF52365
loc_FFF523AF:
  ; XREF IN: 0xFFF5236B(Code_Near_Jump)
  FFF523AF  3F6B07            rtsd    #1Ch, r6-r11
