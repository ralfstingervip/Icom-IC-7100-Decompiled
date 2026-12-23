; ============================================================================
; Function: sub_FFF0A7B1
; Address:  0xFFF0A7B1 - 0xFFF0A7C2 (size=17 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF075B0 (sub_FFF075B0) [Code_Near_Call]
; ============================================================================

sub_FFF0A7B1:
  ; XREF IN: 0xFFF7DB0C(Data_Offset)
  FFF0A7B1  6040              sub     #4, sp
  FFF0A7B3  FB12C6890000      mov.l   #byte_89C6, r1  ; XREF OUT: 0x000089C6:byte_89C6
  FFF0A7B9  EF0F              mov.l   sp, r15
  FFF0A7BB  39F5CD            bsr.w   sub_FFF075B0  ; XREF OUT: 0xFFF075B0:sub_FFF075B0
  FFF0A7BE  5801              movu.b  4+var_4[sp], r1
  FFF0A7C0  6701              rtsd    #1
