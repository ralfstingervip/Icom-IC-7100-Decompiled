; ============================================================================
; Function: sub_FFF253A1
; Address:  0xFFF253A1 - 0xFFF253DE (size=61 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF26612 (sub_FFF2652E) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF2165E (sub_FFF2165E) [Code_Near_Call]
;   -> 0xFFF10C0D (sub_FFF10C0D) [Code_Near_Call]
;   -> 0xFFF25349 (sub_FFF25349) [Code_Near_Call]
; ============================================================================

sub_FFF253A1:
  ; XREF IN: 0xFFF26612(Code_Near_Call)
  FFF253A1  7EA6              push.l  r6
  FFF253A3  FB621BB20000      mov.l   #byte_B21B, r6  ; XREF OUT: 0x0000B21B:byte_B21B
  FFF253A9  EF61              mov.l   r6, r1
  FFF253AB  6643              mov.l   #4, r3
  FFF253AD  754220            mov.l   #20h, r2 ; ' '
  FFF253B0  7F88              sstr.b
  FFF253B2  05ACC2FF          bsr.a   sub_FFF2165E  ; XREF OUT: 0xFFF2165E:sub_FFF2165E
  FFF253B6  6101              cmp     #0, r1
  FFF253B8  2023              beq.b   loc_FFF253DB  ; XREF OUT: 0xFFF253DB:loc_FFF253DB
  FFF253BA  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF253C0  F1502A            bset    #0, 2Ah[r5].b
  FFF253C3  054AB8FE          bsr.a   sub_FFF10C0D  ; XREF OUT: 0xFFF10C0D:sub_FFF10C0D
  FFF253C7  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF253CD  EF12              mov.l   r1, r2
  FFF253CF  F456              btst    #6, [r5].b
  FFF253D1  FCDB32            scgeu.l r3
  FFF253D4  6604              mov.l   #0, r4
  FFF253D6  EF61              mov.l   r6, r1
  FFF253D8  3971FF            bsr.w   sub_FFF25349  ; XREF OUT: 0xFFF25349:sub_FFF25349
loc_FFF253DB:
  ; XREF IN: 0xFFF253B8(Code_Near_Jump)
  FFF253DB  3F6601            rtsd    #4, r6-r6
