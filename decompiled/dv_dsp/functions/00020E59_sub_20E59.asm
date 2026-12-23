; ============================================================================
; Function: sub_20E59
; Address:  0x00020E59 - 0x00020EA3 (size=74 bytes, chunks=1)
; Callers (3):
;   <- 0x00020EC6 (sub_20EA3) [Code_Near_Call]
;   <- 0x000215AF (sub_21562) [Code_Near_Call]
;   <- 0x000215CF (sub_21562) [Code_Near_Call]
; ============================================================================

sub_20E59:
  ; XREF IN: 0x00020EC6(Code_Near_Call), 0x000215AF(Code_Near_Call), 0x000215CF(Code_Near_Call)
  00020E59  3C29              mov     #2, AR1
  00020E5B  124490            cmp     T0 < AR1, TC1
  00020E5E  046422            bcc     loc_20E83, TC1  ; XREF OUT: 0x00020E83:loc_20E83
  00020E61  129840            cmp     AR1 >= T0, TC1
  00020E64  046418            bcc     loc_20E7F, TC1  ; XREF OUT: 0x00020E7F:loc_20E7F
  00020E67  3C49              mov     #4, AR1
  00020E69  129840            cmp     AR1 >= T0, TC1
  00020E6C  66E4              bcc     loc_20E7B, TC1  ; XREF OUT: 0x00020E7B:loc_20E7B
  00020E6E  3C89              mov     #8, AR1
  00020E70  129440            cmp     AR1 < T0, TC1
  00020E73  3C39              mov     #3, AR1
  00020E75  3C49              mov     #4, AR1
  00020E77  9EE4              xccpart TC1
  00020E79  4A0A              b       loc_20E85  ; XREF OUT: 0x00020E85:loc_20E85
loc_20E7B:
  ; XREF IN: 0x00020E6C(Code_Near_Jump)
  00020E7B  4A06              b       loc_20E85  ; XREF OUT: 0x00020E85:loc_20E85
  00020E7D  3D29              || mov #2, AR1
loc_20E7F:
  ; XREF IN: 0x00020E64(Code_Near_Jump)
  00020E7F  4A02              b       loc_20E85  ; XREF OUT: 0x00020E85:loc_20E85
  00020E81  3D19              || mov #1, AR1
loc_20E83:
  ; XREF IN: 0x00020E5E(Code_Near_Jump)
  00020E83  3C09              mov     #0, AR1
loc_20E85:
  ; XREF IN: 0x00020E79(Code_Near_Jump), 0x00020E7B(Code_Near_Jump), 0x00020E7F(Code_Near_Jump)
  00020E85  3C00              mov     #0, AC0
  00020E87  043411            bcc     loc_20E9B, T0 <= #0  ; XREF OUT: 0x00020E9B:loc_20E9B
  00020E8A  7C0001A4          sub     #1, T0, AR2
  00020E8E  52AE              mov     AR2, BRC0
  00020E90  4A85              rptblocal loc_20E99  ; XREF OUT: 0x00020E99:loc_20E99
  00020E92  3595              || neg AR1, T1
  00020E94  ED0318            mov     dbl(*AR0+), AC1
  00020E97  5C55              sfts    AC1, T1
loc_20E99:
  ; XREF IN: 0x00020E90(Data_Informational)
  00020E99  2410              add     AC1, AC0
loc_20E9B:
  ; XREF IN: 0x00020E87(Code_Near_Jump)
  00020E9B  7C000359          sub     #3, AR1, T1
  00020E9F  5C05              sfts    AC0, T1
  00020EA1  4804              ret
