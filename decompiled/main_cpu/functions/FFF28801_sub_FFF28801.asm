; ============================================================================
; Function: sub_FFF28801
; Address:  0xFFF28801 - 0xFFF2884A (size=73 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF1FC76 (sub_FFF1FC64) [Code_Near_Call]
;   <- 0xFFF1FD40 (sub_FFF1FD2E) [Code_Near_Call]
;   <- 0xFFF2879D (sub_FFF28759) [Code_Near_Call]
;   <- 0xFFF287DB (sub_FFF287BA) [Code_Near_Call]
;   <- 0xFFF287F5 (sub_FFF287BA) [Code_Near_Call]
;   <- 0xFFF68621 (sub_FFF685EB) [Code_Near_Call]
;   <- 0xFFF6863E (sub_FFF685EB) [Code_Near_Call]
;   <- 0xFFF68688 (sub_FFF68448) [Code_Near_Call]
; ============================================================================

sub_FFF28801:
  ; XREF IN: 0xFFF1FC76(Code_Near_Call), 0xFFF1FD40(Code_Near_Call), 0xFFF2879D(Code_Near_Call), 0xFFF287DB(Code_Near_Call), 0xFFF287F5(Code_Near_Call), 0xFFF68621(Code_Near_Call), 0xFFF6863E(Code_Near_Call), 0xFFF68688(Code_Near_Call)
  FFF28801  5B11              movu.b  r1, r1
  FFF28803  FB4205AF0000      mov.l   #byte_AF05, r4  ; XREF OUT: 0x0000AF05:byte_AF05
  FFF28809  6C21              shll    #2, r1
  FFF2880B  5B22              movu.b  r2, r2
  FFF2880D  4B14              add     r1, r4
  FFF2880F  6112              cmp     #1, r2
  FFF28811  200C              beq.b   loc_FFF2881D  ; XREF OUT: 0xFFF2881D:loc_FFF2881D
  FFF28813  6122              cmp     #2, r2
  FFF28815  200D              beq.b   loc_FFF28822  ; XREF OUT: 0xFFF28822:loc_FFF28822
  FFF28817  6132              cmp     #3, r2
  FFF28819  200D              beq.b   loc_FFF28826  ; XREF OUT: 0xFFF28826:loc_FFF28826
  FFF2881B  2E0F              bra.b   loc_FFF2882A  ; XREF OUT: 0xFFF2882A:loc_FFF2882A
loc_FFF2881D:
  ; XREF IN: 0xFFF28811(Code_Near_Jump)
  FFF2881D  714301            add     #1, r4, r3
  FFF28820  2E0C              bra.b   loc_FFF2882C  ; XREF OUT: 0xFFF2882C:loc_FFF2882C
loc_FFF28822:
  ; XREF IN: 0xFFF28815(Code_Near_Jump)
  FFF28822  714302            add     #2, r4, r3
  FFF28825  0F                bra.s   loc_FFF2882C  ; XREF OUT: 0xFFF2882C:loc_FFF2882C
loc_FFF28826:
  ; XREF IN: 0xFFF28819(Code_Near_Jump)
  FFF28826  714303            add     #3, r4, r3
  FFF28829  0B                bra.s   loc_FFF2882C  ; XREF OUT: 0xFFF2882C:loc_FFF2882C
loc_FFF2882A:
  ; XREF IN: 0xFFF2881B(Code_Near_Jump)
  FFF2882A  EF43              mov.l   r4, r3
loc_FFF2882C:
  ; XREF IN: 0xFFF28820(Code_Near_Jump), 0xFFF28825(Code_Near_Jump), 0xFFF28829(Code_Near_Jump)
  FFF2882C  5835              movu.b  [r3], r5
  FFF2882E  755580            cmp     #-80h, r5
  FFF28831  2906              blt.b   loc_FFF28837  ; XREF OUT: 0xFFF28837:loc_FFF28837
  FFF28833  7A75              bclr    #7, r5
  FFF28835  C335              mov.b   r5, [r3]
loc_FFF28837:
  ; XREF IN: 0xFFF28831(Code_Near_Jump)
  FFF28837  715401            add     #1, r5, r4
  FFF2883A  C334              mov.b   r4, [r3]
  FFF2883C  5B44              movu.b  r4, r4
  FFF2883E  6104              cmp     #0, r4
  FFF28840  16                beq.s   loc_FFF28846  ; XREF OUT: 0xFFF28846:loc_FFF28846
  FFF28841  755480            cmp     #-80h, r4
  FFF28844  2905              blt.b   loc_FFF28849  ; XREF OUT: 0xFFF28849:loc_FFF28849
loc_FFF28846:
  ; XREF IN: 0xFFF28840(Code_Near_Jump)
  FFF28846  F83401            mov.b   #1, [r3]
loc_FFF28849:
  ; XREF IN: 0xFFF28844(Code_Near_Jump)
  FFF28849  02                rts
