; ============================================================================
; Function: sub_FFF0E601
; Address:  0xFFF0E601 - 0xFFF0E61E (size=29 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF07472 (sub_FFF0744C) [Code_Near_Call]
;   <- 0xFFF074DA (sub_FFF0749A) [Code_Near_Call]
;   <- 0xFFF1013C (sub_FFF100DD) [Code_Near_Call]
;   <- 0xFFF42531 (sub_FFF42500) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF29B19 (sub_FFF29B19) [Code_Near_Call]
; ============================================================================

sub_FFF0E601:
  ; XREF IN: 0xFFF07472(Code_Near_Call), 0xFFF074DA(Code_Near_Call), 0xFFF1013C(Code_Near_Call), 0xFFF42531(Code_Near_Call)
  FFF0E601  7EA6              push.l  r6
  FFF0E603  5B11              movu.b  r1, r1
  FFF0E605  754667            mov.l   #67h, r6 ; 'g'
  FFF0E608  6121              cmp     #2, r1
  FFF0E60A  200F              beq.b   loc_FFF0E619  ; XREF OUT: 0xFFF0E619:loc_FFF0E619
  FFF0E60C  050DB501          bsr.a   sub_FFF29B19  ; XREF OUT: 0xFFF29B19:sub_FFF29B19
  FFF0E610  754632            mov.l   #32h, r6 ; '2'
  FFF0E613  6101              cmp     #0, r1
  FFF0E615  14                beq.s   loc_FFF0E619  ; XREF OUT: 0xFFF0E619:loc_FFF0E619
  FFF0E616  754631            mov.l   #31h, r6 ; '1'
loc_FFF0E619:
  ; XREF IN: 0xFFF0E60A(Code_Near_Jump), 0xFFF0E615(Code_Near_Jump)
  FFF0E619  EF61              mov.l   r6, r1
  FFF0E61B  3F6601            rtsd    #4, r6-r6
