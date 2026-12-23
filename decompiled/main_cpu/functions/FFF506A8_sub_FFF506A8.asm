; ============================================================================
; Function: sub_FFF506A8
; Address:  0xFFF506A8 - 0xFFF506C5 (size=29 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C790 (sub_FFF1C774) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5910A (sub_FFF5910A) [Code_Near_Call]
;   -> 0xFFF50960 (sub_FFF50960) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9EEDC: '                '
; ============================================================================

sub_FFF506A8:
  ; XREF IN: 0xFFF1C790(Code_Near_Call)
  FFF506A8  7EA6              push.l  r6
  FFF506AA  05608A00          bsr.a   sub_FFF5910A  ; XREF OUT: 0xFFF5910A:sub_FFF5910A
  FFF506AE  6606              mov.l   #0, r6
loc_FFF506B0:
  ; XREF IN: 0xFFF506C0(Code_Near_Jump)
  FFF506B0  EF62              mov.l   r6, r2
  FFF506B2  FB12DCEEF9FF      mov.l   #asc_FFF9EEDC, r1; "                "  ; XREF OUT: 0xFFF9EEDC:asc_FFF9EEDC
  FFF506B8  6216              add     #1, r6
  FFF506BA  39A602            bsr.w   sub_FFF50960  ; XREF OUT: 0xFFF50960:sub_FFF50960
  FFF506BD  755619            cmp     #19h, r6
  FFF506C0  29F0              blt.b   loc_FFF506B0  ; XREF OUT: 0xFFF506B0:loc_FFF506B0
  FFF506C2  3F6601            rtsd    #4, r6-r6
