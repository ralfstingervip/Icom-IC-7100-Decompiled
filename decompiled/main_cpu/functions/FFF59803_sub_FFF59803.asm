; ============================================================================
; Function: sub_FFF59803
; Address:  0xFFF59803 - 0xFFF59857 (size=84 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF59A16 (sub_FFF599DD) [Code_Near_Call]
;   <- 0xFFF59A44 (sub_FFF599DD) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF597C0 (sub_FFF597C0) [Code_Near_Call]
;   -> 0xFFF597E1 (sub_FFF597E1) [Code_Near_Call]
;   -> 0xFFF5934D (sub_FFF5934D) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CD75: '        '
; ============================================================================

sub_FFF59803:
  ; XREF IN: 0xFFF59A16(Code_Near_Call), 0xFFF59A44(Code_Near_Call)
  FFF59803  6E69              pushm   r6-r9
  FFF59805  7100C0            add     #-40h, sp, sp
  FFF59808  EF16              mov.l   r1, r6
  FFF5980A  5F29              movu.w  r2, r9
  FFF5980C  EF37              mov.l   r3, r7
  FFF5980E  EF12              mov.l   r1, r2
  FFF59810  EF01              mov.l   sp, r1
  FFF59812  75433F            mov.l   #3Fh, r3 ; '?'
  FFF59815  7F8F              smovf
  FFF59817  71682A            add     #2Ah, r6, r8 ; '*'
  FFF5981A  FB2275CDF9FF      mov.l   #asc_FFF9CD75, r2; "        "  ; XREF OUT: 0xFFF9CD75:asc_FFF9CD75
  FFF59820  EF81              mov.l   r8, r1
  FFF59822  6683              mov.l   #8, r3
  FFF59824  05D71D02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF59828  6101              cmp     #0, r1
  FFF5982A  2011              beq.b   loc_FFF5983B  ; XREF OUT: 0xFFF5983B:loc_FFF5983B
  FFF5982C  EF81              mov.l   r8, r1
  FFF5982E  6683              mov.l   #8, r3
  FFF59830  5F72              movu.w  r7, r2
  FFF59832  398EFF            bsr.w   sub_FFF597C0  ; XREF OUT: 0xFFF597C0:sub_FFF597C0
  FFF59835  710E3D            add     #40h+var_3, sp, r14
  FFF59838  D3E1              mov.w   r1, [r14]
  FFF5983A  08                bra.s   loc_FFF59842  ; XREF OUT: 0xFFF59842:loc_FFF59842
loc_FFF5983B:
  ; XREF IN: 0xFFF5982A(Code_Near_Jump)
  FFF5983B  710E3D            add     #40h+var_3, sp, r14
  FFF5983E  F8E9FFFF          mov.w   #-1, [r14]
loc_FFF59842:
  ; XREF IN: 0xFFF5983A(Code_Near_Jump)
  FFF59842  EF01              mov.l   sp, r1
  FFF59844  6683              mov.l   #8, r3
  FFF59846  EF92              mov.l   r9, r2
  FFF59848  3999FF            bsr.w   sub_FFF597E1  ; XREF OUT: 0xFFF597E1:sub_FFF597E1
  FFF5984B  EF82              mov.l   r8, r2
  FFF5984D  EF01              mov.l   sp, r1
  FFF5984F  EF93              mov.l   r9, r3
  FFF59851  39FCFA            bsr.w   sub_FFF5934D  ; XREF OUT: 0xFFF5934D:sub_FFF5934D
  FFF59854  3F6914            rtsd    #50h, r6-r9
