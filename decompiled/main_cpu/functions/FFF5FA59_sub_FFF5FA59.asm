; ============================================================================
; Function: sub_FFF5FA59
; Address:  0xFFF5FA59 - 0xFFF5FA80 (size=39 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BE81 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5F8AB (sub_FFF5F8AB) [Code_Near_Call]
;   -> 0xFFF5F951 (sub_FFF5F951) [Code_Near_Call]
; ============================================================================

sub_FFF5FA59:
  ; XREF IN: 0xFFF1BE81(Code_Near_Call)
  FFF5FA59  FB429C170000      mov.l   #byte_179C, r4  ; XREF OUT: 0x0000179C:byte_179C
  FFF5FA5F  F84E010002        mov.l   #20001h, [r4]
  FFF5FA64  FB42A4170000      mov.l   #byte_17A4, r4  ; XREF OUT: 0x000017A4:byte_17A4
  FFF5FA6A  F84600            mov.l   #0, [r4]
  FFF5FA6D  FB42A0170000      mov.l   #byte_17A0, r4  ; XREF OUT: 0x000017A0:byte_17A0
  FFF5FA73  F84A0001          mov.l   #100h, [r4]
  FFF5FA77  3934FE            bsr.w   sub_FFF5F8AB  ; XREF OUT: 0xFFF5F8AB:sub_FFF5F8AB
  FFF5FA7A  39D7FE            bsr.w   sub_FFF5F951  ; XREF OUT: 0xFFF5F951:sub_FFF5F951
  FFF5FA7D  6601              mov.l   #0, r1
  FFF5FA7F  02                rts
