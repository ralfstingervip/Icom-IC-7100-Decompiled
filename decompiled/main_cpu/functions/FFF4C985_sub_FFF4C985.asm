; ============================================================================
; Function: sub_FFF4C985
; Address:  0xFFF4C985 - 0xFFF4C9B8 (size=51 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28E3B (sub_FFF28C7C) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF4CEA3 (sub_FFF4CEA3) [Code_Near_Call]
;   -> 0xFFF4F9DB (sub_FFF4F9DB) [Code_Near_Call]
;   -> 0xFFF287BA (sub_FFF287BA) [Code_Near_Call]
; ============================================================================

sub_FFF4C985:
  ; XREF IN: 0xFFF28E3B(Code_Near_Call)
  FFF4C985  6040              sub     #4, sp
  FFF4C987  391C05            bsr.w   sub_FFF4CEA3  ; XREF OUT: 0xFFF4CEA3:sub_FFF4CEA3
  FFF4C98A  FB52D6E60000      mov.l   #byte_E6D6, r5  ; XREF OUT: 0x0000E6D6:byte_E6D6
  FFF4C990  F5570B            btst    #7, 0Bh[r5].b
  FFF4C993  2023              beq.b   loc_FFF4C9B6  ; XREF OUT: 0xFFF4C9B6:loc_FFF4C9B6
  FFF4C995  05463000          bsr.a   sub_FFF4F9DB  ; XREF OUT: 0xFFF4F9DB:sub_FFF4F9DB
  FFF4C999  E301              mov.l   r1, 4+var_4[sp]
  FFF4C99B  5804              movu.b  4+var_4[sp], r4
  FFF4C99D  6104              cmp     #0, r4
  FFF4C99F  2017              beq.b   loc_FFF4C9B6  ; XREF OUT: 0xFFF4C9B6:loc_FFF4C9B6
  FFF4C9A1  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF4C9A7  B959              movu.w  0Ah[r5], r1
  FFF4C9A9  0511BEFD          bsr.a   sub_FFF287BA  ; XREF OUT: 0xFFF287BA:sub_FFF287BA
  FFF4C9AD  FB52D6E60000      mov.l   #byte_E6D6, r5  ; XREF OUT: 0x0000E6D6:byte_E6D6
  FFF4C9B3  F15F0B            bclr    #7, 0Bh[r5].b
loc_FFF4C9B6:
  ; XREF IN: 0xFFF4C993(Code_Near_Jump), 0xFFF4C99F(Code_Near_Jump)
  FFF4C9B6  6701              rtsd    #1
