; ============================================================================
; Function: sub_FFF17C27
; Address:  0xFFF17C27 - 0xFFF17C50 (size=41 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF08911 (sub_FFF0887C) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF17D3C (sub_FFF17D3C) [Code_Near_Call]
; ============================================================================

sub_FFF17C27:
  ; XREF IN: 0xFFF08911(Code_Near_Call)
  FFF17C27  6080              sub     #8, sp
  FFF17C29  391301            bsr.w   sub_FFF17D3C  ; XREF OUT: 0xFFF17D3C:sub_FFF17D3C
  FFF17C2C  FB52A3A80000      mov.l   #byte_A8A3, r5  ; XREF OUT: 0x0000A8A3:byte_A8A3
  FFF17C32  C050              mov.b   [r5], 8+var_8[sp]
  FFF17C34  F007              bset    #7, [sp].b
  FFF17C36  FB425EA80000      mov.l   #byte_A85E, r4  ; XREF OUT: 0x0000A85E:byte_A85E
  FFF17C3C  F006              bset    #6, [sp].b
  FFF17C3E  C44004            mov.b   [r4], 8+var_4[sp]
  FFF17C41  C005              mov.b   8+var_8[sp], [r5]
  FFF17C43  B105              movu.b  8+var_4[sp], r5
  FFF17C45  7625E100          and     #0E1h, r5
  FFF17C49  8105              mov.b   r5, 8+var_4[sp]
  FFF17C4B  C10404            mov.b   8+var_4[sp], [r4]
  FFF17C4E  6702              rtsd    #2
