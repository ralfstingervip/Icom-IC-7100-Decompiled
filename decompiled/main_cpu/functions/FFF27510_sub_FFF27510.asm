; ============================================================================
; Function: sub_FFF27510
; Address:  0xFFF27510 - 0xFFF27572 (size=98 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2750A (sub_FFF2739D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0E98A (sub_FFF0E98A) [Code_Near_Call]
; ============================================================================

sub_FFF27510:
  ; XREF IN: 0xFFF2750A(Code_Near_Call)
  FFF27510  6E68              pushm   r6-r8
  FFF27512  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF27518  F5570E            btst    #7, 0Eh[r5].b
  FFF2751B  FCDB52            scgeu.l r5
  FFF2751E  EF56              mov.l   r5, r6
  FFF27520  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF27526  72581201          add     #112h, r5, r8
  FFF2752A  EF81              mov.l   r8, r1
  FFF2752C  7543B0            mov.l   #-50h, r3
  FFF2752F  754220            mov.l   #20h, r2 ; ' '
  FFF27532  7257B200          add     #0B2h, r5, r7
  FFF27536  7F88              sstr.b
  FFF27538  055274FE          bsr.a   sub_FFF0E98A  ; XREF OUT: 0xFFF0E98A:sub_FFF0E98A
  FFF2753C  6625              mov.l   #2, r5
  FFF2753E  6106              cmp     #0, r6
  FFF27540  13                beq.s   loc_FFF27543  ; XREF OUT: 0xFFF27543:loc_FFF27543
  FFF27541  6685              mov.l   #8, r5
loc_FFF27543:
  ; XREF IN: 0xFFF27540(Code_Near_Jump)
  FFF27543  6602              mov.l   #0, r2
  FFF27545  EF5F              mov.l   r5, r15
  FFF27547  717301            add     #1, r7, r3
  FFF2754A  2E14              bra.b   loc_FFF2755E  ; XREF OUT: 0xFFF2755E:loc_FFF2755E
loc_FFF2754C:
  ; XREF IN: 0xFFF27560(Code_Near_Jump)
  FFF2754C  FF2421            add     r2, r1, r4
  FFF2754F  EF45              mov.l   r4, r5
  FFF27551  FD748508          div     #8, r5
  FFF27555  6385              mul     #8, r5
  FFF27557  4354              sub     r5, r4
  FFF27559  FD2034            mov.b   r4, [r3+]
  FFF2755C  6212              add     #1, r2
loc_FFF2755E:
  ; XREF IN: 0xFFF2754A(Code_Near_Jump)
  FFF2755E  47F2              cmp     r15, r2
  FFF27560  29EC              blt.b   loc_FFF2754C  ; XREF OUT: 0xFFF2754C:loc_FFF2754C
  FFF27562  EF81              mov.l   r8, r1
  FFF27564  FB22298C0000      mov.l   #byte_8C29, r2  ; XREF OUT: 0x00008C29:byte_8C29
  FFF2756A  7543B0            mov.l   #-50h, r3
  FFF2756D  7F8F              smovf
  FFF2756F  3F6803            rtsd    #0Ch, r6-r8
