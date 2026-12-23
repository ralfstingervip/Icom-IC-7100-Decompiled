; ============================================================================
; Function: sub_FFF5C70C
; Address:  0xFFF5C70C - 0xFFF5C73E (size=50 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF59472 (sub_FFF5945E) [Code_Near_Call]
;   <- 0xFFF5C78D (sub_FFF5C73E) [Code_Near_Call]
; ============================================================================

sub_FFF5C70C:
  ; XREF IN: 0xFFF59472(Code_Near_Call), 0xFFF5C78D(Code_Near_Call)
  FFF5C70C  7EA6              push.l  r6
  FFF5C70E  5F16              movu.w  r1, r6
  FFF5C710  6336              mul     #3, r6
  FFF5C712  FB122CFF0000      mov.l   #byte_FF2C, r1  ; XREF OUT: 0x0000FF2C:byte_FF2C
  FFF5C718  4B61              add     r6, r1
  FFF5C71A  6633              mov.l   #3, r3
  FFF5C71C  7542FF            mov.l   #-1, r2
  FFF5C71F  7F88              sstr.b
  FFF5C721  FB12B8090100      mov.l   #byte_109B8, r1  ; XREF OUT: 0x000109B8:byte_109B8
  FFF5C727  4B61              add     r6, r1
  FFF5C729  6633              mov.l   #3, r3
  FFF5C72B  7542FF            mov.l   #-1, r2
  FFF5C72E  7F88              sstr.b
  FFF5C730  FB422CFF0000      mov.l   #byte_FF2C, r4  ; XREF OUT: 0x0000FF2C:byte_FF2C
  FFF5C736  FA44FA1501        mov.b   #1, 15FAh[r4]
  FFF5C73B  3F6601            rtsd    #4, r6-r6
