; ============================================================================
; Function: sub_FFF5E8ED
; Address:  0xFFF5E8ED - 0xFFF5E91A (size=45 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5F764 (sub_FFF5F6C0) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5D47F (sub_FFF5D47F) [Code_Near_Call]
;   -> 0xFFF5DB7D (sub_FFF5DB7D) [Code_Near_Call]
; ============================================================================

sub_FFF5E8ED:
  ; XREF IN: 0xFFF5F764(Code_Near_Call)
  FFF5E8ED  6E68              pushm   r6-r8
  FFF5E8EF  FB123B160100      mov.l   #byte_1163B, r1  ; XREF OUT: 0x0001163B:byte_1163B
  FFF5E8F5  398AEB            bsr.w   sub_FFF5D47F  ; XREF OUT: 0xFFF5D47F:sub_FFF5D47F
  FFF5E8F8  711800            add     #0, r1, r8
  FFF5E8FB  211A              bne.b   loc_FFF5E915  ; XREF OUT: 0xFFF5E915:loc_FFF5E915
  FFF5E8FD  6647              mov.l   #4, r7
  FFF5E8FF  6606              mov.l   #0, r6
loc_FFF5E901:
  ; XREF IN: 0xFFF5E913(Code_Near_Jump)
  FFF5E901  FB123A150100      mov.l   #byte_1153A, r1  ; XREF OUT: 0x0001153A:byte_1153A
  FFF5E907  4B61              add     r6, r1
  FFF5E909  66F2              mov.l   #0Fh, r2
  FFF5E90B  3972F2            bsr.w   sub_FFF5DB7D  ; XREF OUT: 0xFFF5DB7D:sub_FFF5DB7D
  FFF5E90E  71661E            add     #1Eh, r6, r6
  FFF5E911  6017              sub     #1, r7
  FFF5E913  21EE              bne.b   loc_FFF5E901  ; XREF OUT: 0xFFF5E901:loc_FFF5E901
loc_FFF5E915:
  ; XREF IN: 0xFFF5E8FB(Code_Near_Jump)
  FFF5E915  EF81              mov.l   r8, r1
  FFF5E917  3F6803            rtsd    #0Ch, r6-r8
