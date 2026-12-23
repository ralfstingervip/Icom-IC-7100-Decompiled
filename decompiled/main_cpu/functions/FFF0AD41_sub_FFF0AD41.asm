; ============================================================================
; Function: sub_FFF0AD41
; Address:  0xFFF0AD41 - 0xFFF0AD6C (size=43 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF0A9E5 (sub_FFF0A9E5) [Code_Near_Call]
; ============================================================================

sub_FFF0AD41:
  ; XREF IN: 0xFFF7D538(Data_Offset)
  FFF0AD41  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF0AD47  EF14              mov.l   r1, r4
  FFF0AD49  F457              btst    #7, [r5].b
  FFF0AD4B  11                beq.s   loc_FFF0AD54  ; XREF OUT: 0xFFF0AD54:loc_FFF0AD54
  FFF0AD4C  7545FF            mov.l   #-1, r5
  FFF0AD4F  FD2045            mov.b   r5, [r4+]
  FFF0AD52  2E17              bra.b   loc_FFF0AD69  ; XREF OUT: 0xFFF0AD69:loc_FFF0AD69
loc_FFF0AD54:
  ; XREF IN: 0xFFF0AD4B(Code_Near_Jump)
  FFF0AD54  6040              sub     #4, sp
  FFF0AD56  FB52C5D50000      mov.l   #byte_D5C5, r5  ; XREF OUT: 0x0000D5C5:byte_D5C5
  FFF0AD5C  C050              mov.b   [r5], 4+var_4[sp]
  FFF0AD5E  6612              mov.l   #1, r2
  FFF0AD60  EF41              mov.l   r4, r1
  FFF0AD62  3983FC            bsr.w   sub_FFF0A9E5  ; XREF OUT: 0xFFF0A9E5:sub_FFF0A9E5
  FFF0AD65  6240              add     #4, sp
  FFF0AD67  EF14              mov.l   r1, r4
loc_FFF0AD69:
  ; XREF IN: 0xFFF0AD52(Code_Near_Jump)
  FFF0AD69  EF41              mov.l   r4, r1
  FFF0AD6B  02                rts
