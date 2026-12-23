; ============================================================================
; Function: sub_FFF6D9D8
; Address:  0xFFF6D9D8 - 0xFFF6D9FB (size=35 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0DF97 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF6A67E (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A71C (sub_FFF6A2BA) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6D873 (sub_FFF6D873) [Code_Near_Call]
; ============================================================================

sub_FFF6D9D8:
  ; XREF IN: 0xFFF0DF97(Code_Near_Call), 0xFFF6A67E(Code_Near_Call), 0xFFF6A71C(Code_Near_Call)
  FFF6D9D8  7EA6              push.l  r6
  FFF6D9DA  FB527C260100      mov.l   #byte_1267C, r5  ; XREF OUT: 0x0001267C:byte_1267C
  FFF6D9E0  5854              movu.b  [r5], r4
  FFF6D9E2  FB327D260100      mov.l   #byte_1267D, r3  ; XREF OUT: 0x0001267D:byte_1267D
  FFF6D9E8  6606              mov.l   #0, r6
  FFF6D9EA  4434              cmp     [r3], r4
  FFF6D9EC  18                bne.s   loc_FFF6D9F4  ; XREF OUT: 0xFFF6D9F4:loc_FFF6D9F4
  FFF6D9ED  0586FEFF          bsr.a   sub_FFF6D873  ; XREF OUT: 0xFFF6D873:sub_FFF6D873
  FFF6D9F1  6101              cmp     #0, r1
  FFF6D9F3  13                beq.s   loc_FFF6D9F6  ; XREF OUT: 0xFFF6D9F6:loc_FFF6D9F6
loc_FFF6D9F4:
  ; XREF IN: 0xFFF6D9EC(Code_Near_Jump)
  FFF6D9F4  6616              mov.l   #1, r6
loc_FFF6D9F6:
  ; XREF IN: 0xFFF6D9F3(Code_Near_Jump)
  FFF6D9F6  EF61              mov.l   r6, r1
  FFF6D9F8  3F6601            rtsd    #4, r6-r6
