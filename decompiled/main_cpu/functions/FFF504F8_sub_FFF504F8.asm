; ============================================================================
; Function: sub_FFF504F8
; Address:  0xFFF504F8 - 0xFFF50505 (size=90 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF28D89 (sub_FFF28C7C) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF4FF40 (sub_FFF4FF40) [Code_Near_Call]
;   -> 0xFFF5038E (sub_FFF5038E) [Code_Near_Call]
;   -> 0xFFF503AE (sub_FFF503AE) [Code_Near_Call]
;   -> 0xFFF50063 (sub_FFF50063) [Code_Near_Call]
;   -> 0xFFF5044E (sub_FFF5044E) [Code_Near_Call]
;   -> 0xFFF4F3B3 (sub_FFF4F3B3) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF504F8..0xFFF50505 ---
sub_FFF504F8:
  ; XREF IN: 0xFFF28D89(Code_Near_Call)
  FFF504F8  396BFB            bsr.w   sub_FFF50063  ; XREF OUT: 0xFFF50063:sub_FFF50063
  FFF504FB  3953FF            bsr.w   sub_FFF5044E  ; XREF OUT: 0xFFF5044E:sub_FFF5044E
  FFF504FE  05B5EEFF          bsr.a   sub_FFF4F3B3  ; XREF OUT: 0xFFF4F3B3:sub_FFF4F3B3
  FFF50502  38E2FE            bra.w   loc_FFF503E4  ; XREF OUT: 0xFFF503E4:loc_FFF503E4
; --- Chunk 0xFFF503E4..0xFFF50431 ---
loc_FFF503E4:
  ; XREF IN: 0xFFF50502(Code_Near_Jump)
  FFF503E4  7EA6              push.l  r6
  FFF503E6  6621              mov.l   #2, r1
  FFF503E8  3958FB            bsr.w   sub_FFF4FF40  ; XREF OUT: 0xFFF4FF40:sub_FFF4FF40
  FFF503EB  EF16              mov.l   r1, r6
  FFF503ED  6111              cmp     #1, r1
  FFF503EF  15                beq.s   loc_FFF503F4  ; XREF OUT: 0xFFF503F4:loc_FFF503F4
  FFF503F0  6121              cmp     #2, r1
  FFF503F2  213C              bne.b   loc_FFF5042E  ; XREF OUT: 0xFFF5042E:loc_FFF5042E
loc_FFF503F4:
  ; XREF IN: 0xFFF503EF(Code_Near_Jump)
  FFF503F4  FB42B80D0000      mov.l   #byte_DB8, r4  ; XREF OUT: 0x00000DB8:byte_DB8
  FFF503FA  EC45              mov.l   [r4], r5
  FFF503FC  6105              cmp     #0, r5
  FFF503FE  2130              bne.b   loc_FFF5042E  ; XREF OUT: 0xFFF5042E:loc_FFF5042E
  FFF50400  398EFF            bsr.w   sub_FFF5038E  ; XREF OUT: 0xFFF5038E:sub_FFF5038E
  FFF50403  755185            cmp     #-7Bh, r1
  FFF50406  240F              bgtu.b  loc_FFF50415  ; XREF OUT: 0xFFF50415:loc_FFF50415
  FFF50408  FB520EE90000      mov.l   #byte_E90E, r5  ; XREF OUT: 0x0000E90E:byte_E90E
  FFF5040E  F456              btst    #6, [r5].b
  FFF50410  1D                bne.s   loc_FFF50415  ; XREF OUT: 0xFFF50415:loc_FFF50415
  FFF50411  6602              mov.l   #0, r2
  FFF50413  2E16              bra.b   loc_FFF50429  ; XREF OUT: 0xFFF50429:loc_FFF50429
loc_FFF50415:
  ; XREF IN: 0xFFF50406(Code_Near_Jump), 0xFFF50410(Code_Near_Jump)
  FFF50415  755196            cmp     #-6Ah, r1
  FFF50418  2316              bltu.b  loc_FFF5042E  ; XREF OUT: 0xFFF5042E:loc_FFF5042E
  FFF5041A  FB520EE90000      mov.l   #byte_E90E, r5  ; XREF OUT: 0x0000E90E:byte_E90E
  FFF50420  F456              btst    #6, [r5].b
  FFF50422  200C              beq.b   loc_FFF5042E  ; XREF OUT: 0xFFF5042E:loc_FFF5042E
  FFF50424  F457              btst    #7, [r5].b
  FFF50426  18                bne.s   loc_FFF5042E  ; XREF OUT: 0xFFF5042E:loc_FFF5042E
  FFF50427  6612              mov.l   #1, r2
loc_FFF50429:
  ; XREF IN: 0xFFF50413(Code_Near_Jump)
  FFF50429  EF61              mov.l   r6, r1
  FFF5042B  3983FF            bsr.w   sub_FFF503AE  ; XREF OUT: 0xFFF503AE:sub_FFF503AE
loc_FFF5042E:
  ; XREF IN: 0xFFF503F2(Code_Near_Jump), 0xFFF503FE(Code_Near_Jump), 0xFFF50418(Code_Near_Jump), 0xFFF50422(Code_Near_Jump), 0xFFF50426(Code_Near_Jump)
  FFF5042E  3F6601            rtsd    #4, r6-r6
