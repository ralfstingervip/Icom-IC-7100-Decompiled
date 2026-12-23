; ============================================================================
; Function: sub_FFF69FD6
; Address:  0xFFF69FD6 - 0xFFF6A016 (size=64 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6A366 (sub_FFF6A2BA) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF5E27D (sub_FFF5E27D) [Code_Near_Call]
;   -> 0xFFF650D7 (sub_FFF650D7) [Code_Near_Call]
;   -> 0xFFF5CFDB (sub_FFF5CFDB) [Code_Near_Call]
; ============================================================================

sub_FFF69FD6:
  ; XREF IN: 0xFFF6A366(Code_Near_Call)
  FFF69FD6  7EA6              push.l  r6
  FFF69FD8  6040              sub     #4, sp
  FFF69FDA  FB62581C0100      mov.l   #byte_11C58, r6  ; XREF OUT: 0x00011C58:byte_11C58
  FFF69FE0  5B15              movu.b  r1, r5
  FFF69FE2  C361              mov.b   r1, [r6]
  FFF69FE4  75553B            cmp     #3Bh, r5 ; ';'
  FFF69FE7  212A              bne.b   loc_FFF6A011  ; XREF OUT: 0xFFF6A011:loc_FFF6A011
  FFF69FE9  EF01              mov.l   sp, r1
  FFF69FEB  059242FF          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF69FEF  6101              cmp     #0, r1
  FFF69FF1  16                beq.s   loc_FFF69FF7  ; XREF OUT: 0xFFF69FF7:loc_FFF69FF7
  FFF69FF2  7501FF            cmp     #-1, r1
  FFF69FF5  211C              bne.b   loc_FFF6A011  ; XREF OUT: 0xFFF6A011:loc_FFF6A011
loc_FFF69FF7:
  ; XREF IN: 0xFFF69FF1(Code_Near_Jump)
  FFF69FF7  FB12B81C0100      mov.l   #byte_11CB8, r1  ; XREF OUT: 0x00011CB8:byte_11CB8
  FFF69FFD  6602              mov.l   #0, r2
  FFF69FFF  05D8B0FF          bsr.a   sub_FFF650D7  ; XREF OUT: 0xFFF650D7:sub_FFF650D7
  FFF6A003  6101              cmp     #0, r1
  FFF6A005  1D                bne.s   loc_FFF6A00A  ; XREF OUT: 0xFFF6A00A:loc_FFF6A00A
  FFF6A006  F8643C            mov.b   #3Ch, [r6] ; '<'
  FFF6A009  0C                bra.s   loc_FFF6A00D  ; XREF OUT: 0xFFF6A00D:loc_FFF6A00D
loc_FFF6A00A:
  ; XREF IN: 0xFFF6A005(Code_Near_Jump)
  FFF6A00A  F86400            mov.b   #0, [r6]
loc_FFF6A00D:
  ; XREF IN: 0xFFF6A009(Code_Near_Jump)
  FFF6A00D  05CE2FFF          bsr.a   sub_FFF5CFDB  ; XREF OUT: 0xFFF5CFDB:sub_FFF5CFDB
loc_FFF6A011:
  ; XREF IN: 0xFFF69FE7(Code_Near_Jump), 0xFFF69FF5(Code_Near_Jump)
  FFF6A011  5861              movu.b  [r6], r1
  FFF6A013  3F6602            rtsd    #8, r6-r6
