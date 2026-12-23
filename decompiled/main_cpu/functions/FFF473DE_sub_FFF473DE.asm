; ============================================================================
; Function: sub_FFF473DE
; Address:  0xFFF473DE - 0xFFF47422 (size=68 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF47422 (sub_FFF47422) [Code_Near_Call]
;   <- 0xFFF47935 (sub_FFF47935) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF54E36 (sub_FFF54E36) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; ============================================================================

sub_FFF473DE:
  ; XREF IN: 0xFFF47422(Code_Near_Call), 0xFFF47935(Code_Near_Call)
  FFF473DE  7EA6              push.l  r6
  FFF473E0  FB4248C30000      mov.l   #byte_C348, r4  ; XREF OUT: 0x0000C348:byte_C348
  FFF473E6  B04D              movu.b  1[r4], r5
  FFF473E8  6606              mov.l   #0, r6
  FFF473EA  6105              cmp     #0, r5
  FFF473EC  2031              beq.b   loc_FFF4741D  ; XREF OUT: 0xFFF4741D:loc_FFF4741D
  FFF473EE  5845              movu.b  [r4], r5
  FFF473F0  6105              cmp     #0, r5
  FFF473F2  202B              beq.b   loc_FFF4741D  ; XREF OUT: 0xFFF4741D:loc_FFF4741D
  FFF473F4  0542DA00          bsr.a   sub_FFF54E36  ; XREF OUT: 0xFFF54E36:sub_FFF54E36
  FFF473F8  6101              cmp     #0, r1
  FFF473FA  2123              bne.b   loc_FFF4741D  ; XREF OUT: 0xFFF4741D:loc_FFF4741D
  FFF473FC  FB52E1E90000      mov.l   #byte_E9E1, r5  ; XREF OUT: 0x0000E9E1:byte_E9E1
  FFF47402  F457              btst    #7, [r5].b
  FFF47404  2119              bne.b   loc_FFF4741D  ; XREF OUT: 0xFFF4741D:loc_FFF4741D
  FFF47406  FB2291CCF9FF      mov.l   #unk_FFF9CC91, r2  ; XREF OUT: 0xFFF9CC91:unk_FFF9CC91
  FFF4740C  FB1222EA0000      mov.l   #byte_EA22, r1  ; XREF OUT: 0x0000EA22:byte_EA22
  FFF47412  6683              mov.l   #8, r3
  FFF47414  05E74103          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF47418  6101              cmp     #0, r1
  FFF4741A  13                beq.s   loc_FFF4741D  ; XREF OUT: 0xFFF4741D:loc_FFF4741D
  FFF4741B  6616              mov.l   #1, r6
loc_FFF4741D:
  ; XREF IN: 0xFFF473EC(Code_Near_Jump), 0xFFF473F2(Code_Near_Jump), 0xFFF473FA(Code_Near_Jump), 0xFFF47404(Code_Near_Jump), 0xFFF4741A(Code_Near_Jump)
  FFF4741D  EF61              mov.l   r6, r1
  FFF4741F  3F6601            rtsd    #4, r6-r6
