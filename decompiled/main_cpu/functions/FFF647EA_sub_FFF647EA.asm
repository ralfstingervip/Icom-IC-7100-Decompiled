; ============================================================================
; Function: sub_FFF647EA
; Address:  0xFFF647EA - 0xFFF64871 (size=135 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF64706 (sub_FFF646A8) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF63BCD (sub_FFF63BCD) [Code_Near_Call]
;   -> 0xFFF6457D (sub_FFF6457D) [Code_Near_Call]
;   -> 0xFFF643D1 (sub_FFF643D1) [Code_Near_Call]
; ============================================================================

sub_FFF647EA:
  ; XREF IN: 0xFFF64706(Code_Near_Call)
  FFF647EA  6E69              pushm   r6-r9
  FFF647EC  EF37              mov.l   r3, r7
  FFF647EE  FB3220190000      mov.l   #byte_1920, r3  ; XREF OUT: 0x00001920:byte_1920
  FFF647F4  EF48              mov.l   r4, r8
  FFF647F6  EC34              mov.l   [r3], r4
  FFF647F8  EF16              mov.l   r1, r6
  FFF647FA  6603              mov.l   #0, r3
  FFF647FC  7504FF            cmp     #-1, r4
  FFF647FF  1B                bne.s   loc_FFF64802  ; XREF OUT: 0xFFF64802:loc_FFF64802
  FFF64800  6613              mov.l   #1, r3
loc_FFF64802:
  ; XREF IN: 0xFFF647FF(Code_Near_Jump)
  FFF64802  F82401            mov.b   #1, [r2]
  FFF64805  FB5240190000      mov.l   #byte_1940, r5  ; XREF OUT: 0x00001940:byte_1940
  FFF6480B  EF24              mov.l   r2, r4
  FFF6480D  EC52              mov.l   [r5], r2
  FFF6480F  EF61              mov.l   r6, r1
  FFF64811  39BCF3            bsr.w   sub_FFF63BCD  ; XREF OUT: 0xFFF63BCD:sub_FFF63BCD
  FFF64814  C371              mov.b   r1, [r7]
  FFF64816  6101              cmp     #0, r1
  FFF64818  2156              bne.b   loc_FFF6486E  ; XREF OUT: 0xFFF6486E:loc_FFF6486E
  FFF6481A  FB9238190000      mov.l   #byte_1938, r9  ; XREF OUT: 0x00001938:byte_1938
  FFF64820  EC91              mov.l   [r9], r1
  FFF64822  FBF23C190000      mov.l   #byte_193C, r15  ; XREF OUT: 0x0000193C:byte_193C
  FFF64828  F8F600            mov.l   #0, [r15]
  FFF6482B  6101              cmp     #0, r1
  FFF6482D  280E              bge.b   loc_FFF6483B  ; XREF OUT: 0xFFF6483B:loc_FFF6483B
  FFF6482F  FB521C180000      mov.l   #byte_181C, r5  ; XREF OUT: 0x0000181C:byte_181C
  FFF64835  0689510C          add     30h[r5].l, r1
  FFF64839  E391              mov.l   r1, [r9]
loc_FFF6483B:
  ; XREF IN: 0xFFF6482D(Code_Near_Jump)
  FFF6483B  3942FD            bsr.w   sub_FFF6457D  ; XREF OUT: 0xFFF6457D:sub_FFF6457D
  FFF6483E  E391              mov.l   r1, [r9]
  FFF64840  EF12              mov.l   r1, r2
  FFF64842  EC61              mov.l   [r6], r1
  FFF64844  398DFB            bsr.w   sub_FFF643D1  ; XREF OUT: 0xFFF643D1:sub_FFF643D1
  FFF64847  C371              mov.b   r1, [r7]
  FFF64849  6101              cmp     #0, r1
  FFF6484B  17                beq.s   loc_FFF64852  ; XREF OUT: 0xFFF64852:loc_FFF64852
  FFF6484C  F88401            mov.b   #1, [r8]
  FFF6484F  3F6904            rtsd    #10h, r6-r9
loc_FFF64852:
  ; XREF IN: 0xFFF6484B(Code_Near_Jump)
  FFF64852  EC93              mov.l   [r9], r3
  FFF64854  FB5234190000      mov.l   #byte_1934, r5  ; XREF OUT: 0x00001934:byte_1934
  FFF6485A  068053            sub     [r5].l, r3
  FFF6485D  FBF23C190000      mov.l   #byte_193C, r15  ; XREF OUT: 0x0000193C:byte_193C
  FFF64863  FB42BE180100      mov.l   #byte_118BE, r4  ; XREF OUT: 0x000118BE:byte_118BE
  FFF64869  E3F3              mov.l   r3, [r15]
  FFF6486B  F84400            mov.b   #0, [r4]
loc_FFF6486E:
  ; XREF IN: 0xFFF64818(Code_Near_Jump)
  FFF6486E  3F6904            rtsd    #10h, r6-r9
