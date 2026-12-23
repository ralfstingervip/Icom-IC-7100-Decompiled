; ============================================================================
; Function: sub_FFFFC575
; Address:  0xFFFFC575 - 0xFFFFC586 (size=17 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFC5BA (boot_reset) [Code_Near_Call]
; Callees (1):
;   -> 0xFFFFC163 (sub_FFFFC163) [Code_Near_Jump]
; Strings referenced (2):
;   0xFFFFC028: 'Icom Inc'
;   0xFFFFBFF0: 'Icom Inc'
; ============================================================================

sub_FFFFC575:
  ; XREF IN: 0xFFFFC5BA(Code_Near_Call)
  FFFFC575  FB2228C0FFFF      mov.l   #aIcomInc, r2; "Icom Inc"  ; XREF OUT: 0xFFFFC028:aIcomInc
  FFFFC57B  FB12F0BFFFFF      mov.l   #str_boot_vendor_id, r1; "Icom Inc"  ; XREF OUT: 0xFFFFBFF0:str_boot_vendor_id
  FFFFC581  6693              mov.l   #9, r3
  FFFFC583  38E0FB            bra.w   sub_FFFFC163  ; XREF OUT: 0xFFFFC163:sub_FFFFC163
