; ============================================================================
; Function: sub_FFF6C3CA
; Address:  0xFFF6C3CA - 0xFFF6C42E (size=100 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6C80D (sub_FFF6C663) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5CBFC (sub_FFF5CBFC) [Code_Near_Call]
;   -> 0xFFF6C2C9 (sub_FFF6C2C9) [Code_Near_Call]
; ============================================================================

sub_FFF6C3CA:
  ; XREF IN: 0xFFF6C80D(Code_Near_Call)
  FFF6C3CA  7EA6              push.l  r6
  FFF6C3CC  7100F0            add     #-10h, sp, sp
  FFF6C3CF  B02D              movu.b  1[r2], r5
  FFF6C3D1  EF16              mov.l   r1, r6
  FFF6C3D3  EF31              mov.l   r3, r1
  FFF6C3D5  6604              mov.l   #0, r4
  FFF6C3D7  7555FF            cmp     #-1, r5
  FFF6C3DA  204F              beq.b   loc_FFF6C429  ; XREF OUT: 0xFFF6C429:loc_FFF6C429
  FFF6C3DC  B0A5              movu.b  2[r2], r5
  FFF6C3DE  7555FF            cmp     #-1, r5
  FFF6C3E1  2048              beq.b   loc_FFF6C429  ; XREF OUT: 0xFFF6C429:loc_FFF6C429
  FFF6C3E3  F8090201          mov.w   #102h, 10h+var_10[sp]
  FFF6C3E7  3C0200            mov.b   #0, 10h+var_E[sp]
  FFF6C3EA  C5200104          mov.b   1[r2], 10h+var_C[sp]
  FFF6C3EE  C5200205          mov.b   2[r2], 10h+var_B[sp]
  FFF6C3F2  B0AB              movu.b  3[r2], r3
  FFF6C3F4  EF35              mov.l   r3, r5
  FFF6C3F6  64F5              and     #0Fh, r5
  FFF6C3F8  61A5              cmp     #0Ah, r5
  FFF6C3FA  280C              bge.b   loc_FFF6C406  ; XREF OUT: 0xFFF6C406:loc_FFF6C406
  FFF6C3FC  FDA434            shar    #4, r3, r4
  FFF6C3FF  6164              cmp     #6, r4
  FFF6C401  2805              bge.b   loc_FFF6C406  ; XREF OUT: 0xFFF6C406:loc_FFF6C406
  FFF6C403  8183              mov.b   r3, 10h+var_A[sp]
  FFF6C405  0C                bra.s   loc_FFF6C409  ; XREF OUT: 0xFFF6C409:loc_FFF6C409
loc_FFF6C406:
  ; XREF IN: 0xFFF6C3FA(Code_Near_Jump), 0xFFF6C401(Code_Near_Jump)
  FFF6C406  3C0600            mov.b   #0, 10h+var_A[sp]
loc_FFF6C409:
  ; XREF IN: 0xFFF6C405(Code_Near_Jump)
  FFF6C409  6040              sub     #4, sp
  FFF6C40B  D301              mov.w   r1, 14h+var_14[sp]
  FFF6C40D  710408            add     #14h+var_C, sp, r4
  FFF6C410  710304            add     #14h+var_10, sp, r3
  FFF6C413  71020C            add     #14h+var_8, sp, r2
  FFF6C416  710110            add     #14h+var_4, sp, r1
  FFF6C419  05E307FF          bsr.a   sub_FFF5CBFC  ; XREF OUT: 0xFFF5CBFC:sub_FFF5CBFC
  FFF6C41D  6240              add     #4, sp
  FFF6C41F  710208            add     #10h+var_8, sp, r2
  FFF6C422  EF61              mov.l   r6, r1
  FFF6C424  39A5FE            bsr.w   sub_FFF6C2C9  ; XREF OUT: 0xFFF6C2C9:sub_FFF6C2C9
  FFF6C427  EF14              mov.l   r1, r4
loc_FFF6C429:
  ; XREF IN: 0xFFF6C3DA(Code_Near_Jump), 0xFFF6C3E1(Code_Near_Jump)
  FFF6C429  EF41              mov.l   r4, r1
  FFF6C42B  3F6605            rtsd    #14h, r6-r6
