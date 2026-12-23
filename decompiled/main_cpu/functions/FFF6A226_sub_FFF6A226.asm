; ============================================================================
; Function: sub_FFF6A226
; Address:  0xFFF6A226 - 0xFFF6A2BA (size=148 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6A920 (sub_FFF6A2BA) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF10EC0 (sub_FFF10EC0) [Code_Near_Call]
;   -> 0xFFF0C17D (sub_FFF0C17D) [Code_Near_Call]
;   -> 0xFFF0E44E (sub_FFF0E44E) [Code_Near_Call]
;   -> 0xFFF0E45D (sub_FFF0E45D) [Code_Near_Call]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Call]
; ============================================================================

sub_FFF6A226:
  ; XREF IN: 0xFFF6A920(Code_Near_Call)
  FFF6A226  7EA6              push.l  r6
  FFF6A228  05986CFA          bsr.a   sub_FFF10EC0  ; XREF OUT: 0xFFF10EC0:sub_FFF10EC0
  FFF6A22C  EF16              mov.l   r1, r6
  FFF6A22E  054F1FFA          bsr.a   sub_FFF0C17D  ; XREF OUT: 0xFFF0C17D:sub_FFF0C17D
  FFF6A232  6121              cmp     #2, r1
  FFF6A234  2010              beq.b   loc_FFF6A244  ; XREF OUT: 0xFFF6A244:loc_FFF6A244
  FFF6A236  6131              cmp     #3, r1
  FFF6A238  2043              beq.b   loc_FFF6A27B  ; XREF OUT: 0xFFF6A27B:loc_FFF6A27B
  FFF6A23A  6151              cmp     #5, r1
  FFF6A23C  204D              beq.b   loc_FFF6A289  ; XREF OUT: 0xFFF6A289:loc_FFF6A289
  FFF6A23E  6141              cmp     #4, r1
  FFF6A240  205E              beq.b   loc_FFF6A29E  ; XREF OUT: 0xFFF6A29E:loc_FFF6A29E
  FFF6A242  2E75              bra.b   loc_FFF6A2B7  ; XREF OUT: 0xFFF6A2B7:loc_FFF6A2B7
loc_FFF6A244:
  ; XREF IN: 0xFFF6A234(Code_Near_Jump)
  FFF6A244  FB52C38A0000      mov.l   #byte_8AC3, r5  ; XREF OUT: 0x00008AC3:byte_8AC3
  FFF6A24A  5853              movu.b  [r5], r3
  FFF6A24C  FB22C58A0000      mov.l   #byte_8AC5, r2  ; XREF OUT: 0x00008AC5:byte_8AC5
  FFF6A252  4423              cmp     [r2], r3
  FFF6A254  12                beq.s   loc_FFF6A25E  ; XREF OUT: 0xFFF6A25E:loc_FFF6A25E
  FFF6A255  FB42302C0000      mov.l   #byte_2C30, r4  ; XREF OUT: 0x00002C30:byte_2C30
  FFF6A25B  F84500            mov.w   #0, [r4]
loc_FFF6A25E:
  ; XREF IN: 0xFFF6A254(Code_Near_Jump)
  FFF6A25E  C323              mov.b   r3, [r2]
  FFF6A260  6103              cmp     #0, r3
  FFF6A262  2010              beq.b   loc_FFF6A272  ; XREF OUT: 0xFFF6A272:loc_FFF6A272
  FFF6A264  755659            cmp     #59h, r6 ; 'Y'
  FFF6A267  2150              bne.b   loc_FFF6A2B7  ; XREF OUT: 0xFFF6A2B7:loc_FFF6A2B7
  FFF6A269  6603              mov.l   #0, r3
  FFF6A26B  EF32              mov.l   r3, r2
  FFF6A26D  754159            mov.l   #59h, r1 ; 'Y'
  FFF6A270  2E40              bra.b   loc_FFF6A2B0  ; XREF OUT: 0xFFF6A2B0:loc_FFF6A2B0
loc_FFF6A272:
  ; XREF IN: 0xFFF6A262(Code_Near_Jump)
  FFF6A272  6603              mov.l   #0, r3
  FFF6A274  EF32              mov.l   r3, r2
  FFF6A276  754157            mov.l   #57h, r1 ; 'W'
  FFF6A279  2E37              bra.b   loc_FFF6A2B0  ; XREF OUT: 0xFFF6A2B0:loc_FFF6A2B0
loc_FFF6A27B:
  ; XREF IN: 0xFFF6A238(Code_Near_Jump)
  FFF6A27B  755658            cmp     #58h, r6 ; 'X'
  FFF6A27E  2139              bne.b   loc_FFF6A2B7  ; XREF OUT: 0xFFF6A2B7:loc_FFF6A2B7
  FFF6A280  6603              mov.l   #0, r3
  FFF6A282  EF32              mov.l   r3, r2
  FFF6A284  754158            mov.l   #58h, r1 ; 'X'
  FFF6A287  2E29              bra.b   loc_FFF6A2B0  ; XREF OUT: 0xFFF6A2B0:loc_FFF6A2B0
loc_FFF6A289:
  ; XREF IN: 0xFFF6A23C(Code_Near_Jump)
  FFF6A289  05C541FA          bsr.a   sub_FFF0E44E  ; XREF OUT: 0xFFF0E44E:sub_FFF0E44E
  FFF6A28D  6603              mov.l   #0, r3
  FFF6A28F  EF32              mov.l   r3, r2
  FFF6A291  6101              cmp     #0, r1
  FFF6A293  1E                bne.s   loc_FFF6A299  ; XREF OUT: 0xFFF6A299:loc_FFF6A299
  FFF6A294  754125            mov.l   #25h, r1 ; '%'
  FFF6A297  2E19              bra.b   loc_FFF6A2B0  ; XREF OUT: 0xFFF6A2B0:loc_FFF6A2B0
loc_FFF6A299:
  ; XREF IN: 0xFFF6A293(Code_Near_Jump)
  FFF6A299  754124            mov.l   #24h, r1 ; '$'
  FFF6A29C  2E14              bra.b   loc_FFF6A2B0  ; XREF OUT: 0xFFF6A2B0:loc_FFF6A2B0
loc_FFF6A29E:
  ; XREF IN: 0xFFF6A240(Code_Near_Jump)
  FFF6A29E  05BF41FA          bsr.a   sub_FFF0E45D  ; XREF OUT: 0xFFF0E45D:sub_FFF0E45D
  FFF6A2A2  6603              mov.l   #0, r3
  FFF6A2A4  EF32              mov.l   r3, r2
  FFF6A2A6  6101              cmp     #0, r1
  FFF6A2A8  1D                bne.s   loc_FFF6A2AD  ; XREF OUT: 0xFFF6A2AD:loc_FFF6A2AD
  FFF6A2A9  75411D            mov.l   #1Dh, r1
  FFF6A2AC  0C                bra.s   loc_FFF6A2B0  ; XREF OUT: 0xFFF6A2B0:loc_FFF6A2B0
loc_FFF6A2AD:
  ; XREF IN: 0xFFF6A2A8(Code_Near_Jump)
  FFF6A2AD  75411E            mov.l   #1Eh, r1
loc_FFF6A2B0:
  ; XREF IN: 0xFFF6A270(Code_Near_Jump), 0xFFF6A279(Code_Near_Jump), 0xFFF6A287(Code_Near_Jump), 0xFFF6A297(Code_Near_Jump), 0xFFF6A29C(Code_Near_Jump), 0xFFF6A2AC(Code_Near_Jump)
  FFF6A2B0  05FE6CFA          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
  FFF6A2B4  3F6601            rtsd    #4, r6-r6
loc_FFF6A2B7:
  ; XREF IN: 0xFFF6A242(Code_Near_Jump), 0xFFF6A267(Code_Near_Jump), 0xFFF6A27E(Code_Near_Jump)
  FFF6A2B7  3F6601            rtsd    #4, r6-r6
