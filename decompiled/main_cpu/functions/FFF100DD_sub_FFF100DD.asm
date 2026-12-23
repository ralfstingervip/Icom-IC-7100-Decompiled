; ============================================================================
; Function: sub_FFF100DD
; Address:  0xFFF100DD - 0xFFF1017A (size=157 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0F6DB (sub_FFF0F487) [Code_Near_Call]
; Callees (13):
;   -> 0xFFF10DB6 (sub_FFF10DB6) [Code_Near_Call]
;   -> 0xFFF10DB9 (sub_FFF10DB9) [Code_Near_Call]
;   -> 0xFFF10DEE (sub_FFF10DEE) [Code_Near_Call]
;   -> 0xFFF11D35 (sub_FFF11D35) [Code_Near_Call]
;   -> 0xFFF422C0 (sub_FFF422C0) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF23764 (sub_FFF23764) [Code_Near_Call]
;   -> 0xFFF0E601 (sub_FFF0E601) [Code_Near_Call]
;   -> 0xFFF0FE8B (sub_FFF0FE8B) [Code_Near_Call]
;   -> 0xFFF3EEF8 (sub_FFF3EEF8) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Call]
;   -> 0xFFF11A3B (sub_FFF11A3B) [Code_Near_Call]
; ============================================================================

sub_FFF100DD:
  ; XREF IN: 0xFFF0F6DB(Code_Near_Call)
  FFF100DD  7EA6              push.l  r6
  FFF100DF  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF100E5  F55232            btst    #2, 32h[r5].b
  FFF100E8  2021              beq.b   loc_FFF10109  ; XREF OUT: 0xFFF10109:loc_FFF10109
  FFF100EA  6671              mov.l   #7, r1
  FFF100EC  39CA0C            bsr.w   sub_FFF10DB6  ; XREF OUT: 0xFFF10DB6:sub_FFF10DB6
  FFF100EF  39CA0C            bsr.w   sub_FFF10DB9  ; XREF OUT: 0xFFF10DB9:sub_FFF10DB9
  FFF100F2  39FC0C            bsr.w   sub_FFF10DEE  ; XREF OUT: 0xFFF10DEE:sub_FFF10DEE
  FFF100F5  6101              cmp     #0, r1
  FFF100F7  3A8000            beq.w   loc_FFF10177  ; XREF OUT: 0xFFF10177:loc_FFF10177
  FFF100FA  053B1C00          bsr.a   sub_FFF11D35  ; XREF OUT: 0xFFF11D35:sub_FFF11D35
  FFF100FE  6101              cmp     #0, r1
  FFF10100  2170              bne.b   loc_FFF10170  ; XREF OUT: 0xFFF10170:loc_FFF10170
  FFF10102  05BE2103          bsr.a   sub_FFF422C0  ; XREF OUT: 0xFFF422C0:sub_FFF422C0
  FFF10106  3F6601            rtsd    #4, r6-r6
loc_FFF10109:
  ; XREF IN: 0xFFF100E8(Code_Near_Jump)
  FFF10109  66E1              mov.l   #0Eh, r1
  FFF1010B  39AB0C            bsr.w   sub_FFF10DB6  ; XREF OUT: 0xFFF10DB6:sub_FFF10DB6
  FFF1010E  39AB0C            bsr.w   sub_FFF10DB9  ; XREF OUT: 0xFFF10DB9:sub_FFF10DB9
  FFF10111  39DD0C            bsr.w   sub_FFF10DEE  ; XREF OUT: 0xFFF10DEE:sub_FFF10DEE
  FFF10114  6101              cmp     #0, r1
  FFF10116  2061              beq.b   loc_FFF10177  ; XREF OUT: 0xFFF10177:loc_FFF10177
  FFF10118  051D1C00          bsr.a   sub_FFF11D35  ; XREF OUT: 0xFFF11D35:sub_FFF11D35
  FFF1011C  6101              cmp     #0, r1
  FFF1011E  2152              bne.b   loc_FFF10170  ; XREF OUT: 0xFFF10170:loc_FFF10170
  FFF10120  0514E802          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF10124  05EEE802          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF10128  FB12C1D50000      mov.l   #byte_D5C1, r1  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF1012E  05363601          bsr.a   sub_FFF23764  ; XREF OUT: 0xFFF23764:sub_FFF23764
  FFF10132  FB520FD60000      mov.l   #byte_D60F, r5  ; XREF OUT: 0x0000D60F:byte_D60F
  FFF10138  EF16              mov.l   r1, r6
  FFF1013A  5851              movu.b  [r5], r1
  FFF1013C  05C5E4FF          bsr.a   sub_FFF0E601  ; XREF OUT: 0xFFF0E601:sub_FFF0E601
  FFF10140  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF10146  EF13              mov.l   r1, r3
  FFF10148  F457              btst    #7, [r5].b
  FFF1014A  FCDB52            scgeu.l r5
  FFF1014D  6040              sub     #4, sp
  FFF1014F  C305              mov.b   r5, 4+var_4[sp]
  FFF10151  FB52598D0000      mov.l   #byte_8D59, r5  ; XREF OUT: 0x00008D59:byte_8D59
  FFF10157  5854              movu.b  [r5], r4
  FFF10159  6602              mov.l   #0, r2
  FFF1015B  EF61              mov.l   r6, r1
  FFF1015D  392EFD            bsr.w   sub_FFF0FE8B  ; XREF OUT: 0xFFF0FE8B:sub_FFF0FE8B
  FFF10160  6240              add     #4, sp
  FFF10162  6101              cmp     #0, r1
  FFF10164  10                beq.s   loc_FFF1016C  ; XREF OUT: 0xFFF1016C:loc_FFF1016C
  FFF10165  0593ED02          bsr.a   sub_FFF3EEF8  ; XREF OUT: 0xFFF3EEF8:sub_FFF3EEF8
  FFF10169  3F6601            rtsd    #4, r6-r6
loc_FFF1016C:
  ; XREF IN: 0xFFF10164(Code_Near_Jump)
  FFF1016C  3979F2            bsr.w   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
  FFF1016F  08                bra.s   loc_FFF10177  ; XREF OUT: 0xFFF10177:loc_FFF10177
loc_FFF10170:
  ; XREF IN: 0xFFF10100(Code_Near_Jump), 0xFFF1011E(Code_Near_Jump)
  FFF10170  05CB1800          bsr.a   sub_FFF11A3B  ; XREF OUT: 0xFFF11A3B:sub_FFF11A3B
  FFF10174  3F6601            rtsd    #4, r6-r6
loc_FFF10177:
  ; XREF IN: 0xFFF100F7(Code_Near_Jump), 0xFFF10116(Code_Near_Jump), 0xFFF1016F(Code_Near_Jump)
  FFF10177  3F6601            rtsd    #4, r6-r6
