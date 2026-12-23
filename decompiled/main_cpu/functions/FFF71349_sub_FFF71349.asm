; ============================================================================
; Function: sub_FFF71349
; Address:  0xFFF71349 - 0xFFF71378 (size=47 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF71857 (sub_FFF71742) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF71164 (sub_FFF71164) [Code_Near_Call]
;   -> 0xFFF715D5 (sub_FFF715D5) [Code_Near_Call]
;   -> 0xFFF70245 (sub_FFF70245) [Code_Near_Call]
; ============================================================================

sub_FFF71349:
  ; XREF IN: 0xFFF71857(Code_Near_Call)
  FFF71349  7EA6              push.l  r6
  FFF7134B  754680            mov.l   #-80h, r6
loc_FFF7134E:
  ; XREF IN: 0xFFF71361(Code_Near_Jump)
  FFF7134E  3916FE            bsr.w   sub_FFF71164  ; XREF OUT: 0xFFF71164:sub_FFF71164
  FFF71351  6101              cmp     #0, r1
  FFF71353  2909              blt.b   loc_FFF7135C  ; XREF OUT: 0xFFF7135C:loc_FFF7135C
  FFF71355  398002            bsr.w   sub_FFF715D5  ; XREF OUT: 0xFFF715D5:sub_FFF715D5
  FFF71358  6101              cmp     #0, r1
  FFF7135A  2819              bge.b   loc_FFF71373  ; XREF OUT: 0xFFF71373:loc_FFF71373
loc_FFF7135C:
  ; XREF IN: 0xFFF71353(Code_Near_Jump)
  FFF7135C  3908FE            bsr.w   sub_FFF71164  ; XREF OUT: 0xFFF71164:sub_FFF71164
  FFF7135F  6016              sub     #1, r6
  FFF71361  21ED              bne.b   loc_FFF7134E  ; XREF OUT: 0xFFF7134E:loc_FFF7134E
  FFF71363  FB12003243C0      mov.l   #-3FBCCE00h, r1
  FFF71369  05DCEEFF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF7136D  FB16FE            mov.l   #-2, r1
  FFF71370  3F6601            rtsd    #4, r6-r6
loc_FFF71373:
  ; XREF IN: 0xFFF7135A(Code_Near_Jump)
  FFF71373  6601              mov.l   #0, r1
  FFF71375  3F6601            rtsd    #4, r6-r6
