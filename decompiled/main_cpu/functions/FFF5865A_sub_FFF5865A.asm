; ============================================================================
; Function: sub_FFF5865A
; Address:  0xFFF5865A - 0xFFF58686 (size=44 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5892E (sub_FFF58922) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5872F (sub_FFF5872F) [Code_Near_Call]
;   -> 0xFFF587F0 (sub_FFF587F0) [Code_Near_Call]
; ============================================================================

sub_FFF5865A:
  ; XREF IN: 0xFFF5892E(Code_Near_Call)
  FFF5865A  7EA6              push.l  r6
  FFF5865C  FB3228F70000      mov.l   #byte_F728, r3  ; XREF OUT: 0x0000F728:byte_F728
  FFF58662  3C3201            mov.b   #1, 2[r3]
  FFF58665  B19D              movu.b  7[r1], r5
  FFF58667  EF26              mov.l   r2, r6
  FFF58669  755547            cmp     #47h, r5 ; 'G'
  FFF5866C  18                bne.s   loc_FFF58674  ; XREF OUT: 0xFFF58674:loc_FFF58674
  FFF5866D  39C200            bsr.w   sub_FFF5872F  ; XREF OUT: 0xFFF5872F:sub_FFF5872F
  FFF58670  F86401            mov.b   #1, [r6]
  FFF58673  0F                bra.s   loc_FFF5867A  ; XREF OUT: 0xFFF5867A:loc_FFF5867A
loc_FFF58674:
  ; XREF IN: 0xFFF5866C(Code_Near_Jump)
  FFF58674  397C01            bsr.w   sub_FFF587F0  ; XREF OUT: 0xFFF587F0:sub_FFF587F0
  FFF58677  F86400            mov.b   #0, [r6]
loc_FFF5867A:
  ; XREF IN: 0xFFF58673(Code_Near_Jump)
  FFF5867A  FB3228F70000      mov.l   #byte_F728, r3  ; XREF OUT: 0x0000F728:byte_F728
  FFF58680  3C3200            mov.b   #0, 2[r3]
  FFF58683  3F6601            rtsd    #4, r6-r6
