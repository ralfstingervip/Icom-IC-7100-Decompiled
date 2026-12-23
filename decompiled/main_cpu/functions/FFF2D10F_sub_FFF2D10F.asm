; ============================================================================
; Function: sub_FFF2D10F
; Address:  0xFFF2D10F - 0xFFF2D13E (size=47 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF2D037 (sub_FFF2D037) [Code_Near_Call]
; ============================================================================

sub_FFF2D10F:
  ; XREF IN: 0xFFF85D64(Data_Offset)
  FFF2D10F  6E67              pushm   r6-r7
  FFF2D111  EF27              mov.l   r2, r7
  FFF2D113  FB225BC30000      mov.l   #byte_C35B, r2  ; XREF OUT: 0x0000C35B:byte_C35B
  FFF2D119  754314            mov.l   #14h, r3
  FFF2D11C  EF16              mov.l   r1, r6
  FFF2D11E  05DDE404          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF2D122  6101              cmp     #0, r1
  FFF2D124  2012              beq.b   loc_FFF2D136  ; XREF OUT: 0xFFF2D136:loc_FFF2D136
  FFF2D126  FB125BC30000      mov.l   #byte_C35B, r1  ; XREF OUT: 0x0000C35B:byte_C35B
  FFF2D12C  754314            mov.l   #14h, r3
  FFF2D12F  EF62              mov.l   r6, r2
  FFF2D131  7F8F              smovf
  FFF2D133  3904FF            bsr.w   sub_FFF2D037  ; XREF OUT: 0xFFF2D037:sub_FFF2D037
loc_FFF2D136:
  ; XREF IN: 0xFFF2D124(Code_Near_Jump)
  FFF2D136  F87404            mov.b   #4, [r7]
  FFF2D139  6611              mov.l   #1, r1
  FFF2D13B  3F6702            rtsd    #8, r6-r7
