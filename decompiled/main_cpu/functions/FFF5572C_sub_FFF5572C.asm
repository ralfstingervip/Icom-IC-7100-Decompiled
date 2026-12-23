; ============================================================================
; Function: sub_FFF5572C
; Address:  0xFFF5572C - 0xFFF5573B (size=15 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF55713 (sub_FFF55713) [Code_Near_Call]
; ============================================================================

sub_FFF5572C:
  ; XREF IN: 0xFFF20168(Data_Offset)
  FFF5572C  7EA6              push.l  r6
  FFF5572E  EF16              mov.l   r1, r6
  FFF55730  39E3FF            bsr.w   sub_FFF55713  ; XREF OUT: 0xFFF55713:sub_FFF55713
  FFF55733  F86404            mov.b   #4, [r6]
  FFF55736  6621              mov.l   #2, r1
  FFF55738  3F6601            rtsd    #4, r6-r6
