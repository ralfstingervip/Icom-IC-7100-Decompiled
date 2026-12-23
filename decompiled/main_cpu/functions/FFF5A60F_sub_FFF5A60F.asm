; ============================================================================
; Function: sub_FFF5A60F
; Address:  0xFFF5A60F - 0xFFF5A646 (size=55 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5A6B7 (sub_FFF5A646) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF58EEF (sub_FFF58EEF) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CDE1: '        '
; ============================================================================

sub_FFF5A60F:
  ; XREF IN: 0xFFF5A6B7(Code_Near_Call)
  FFF5A60F  7EA6              push.l  r6
  FFF5A611  EF26              mov.l   r2, r6
  FFF5A613  5F32              movu.w  r3, r2
  FFF5A615  7702FFFF00        cmp     #0FFFFh, r2
  FFF5A61A  2110              bne.b   loc_FFF5A62A  ; XREF OUT: 0xFFF5A62A:loc_FFF5A62A
  FFF5A61C  6683              mov.l   #8, r3
  FFF5A61E  EF12              mov.l   r1, r2
  FFF5A620  EF61              mov.l   r6, r1
  FFF5A622  7F8F              smovf
  FFF5A624  3C6747            mov.b   #47h, 7[r6] ; 'G'
  FFF5A627  3F6601            rtsd    #4, r6-r6
loc_FFF5A62A:
  ; XREF IN: 0xFFF5A61A(Code_Near_Jump)
  FFF5A62A  EF61              mov.l   r6, r1
  FFF5A62C  05C3E8FF          bsr.a   sub_FFF58EEF  ; XREF OUT: 0xFFF58EEF:sub_FFF58EEF
  FFF5A630  B1ED              movu.b  7[r6], r5
  FFF5A632  755547            cmp     #47h, r5 ; 'G'
  FFF5A635  200E              beq.b   loc_FFF5A643  ; XREF OUT: 0xFFF5A643:loc_FFF5A643
  FFF5A637  FB22E1CDF9FF      mov.l   #asc_FFF9CDE1, r2; "        "  ; XREF OUT: 0xFFF9CDE1:asc_FFF9CDE1
  FFF5A63D  6683              mov.l   #8, r3
  FFF5A63F  EF61              mov.l   r6, r1
  FFF5A641  7F8F              smovf
loc_FFF5A643:
  ; XREF IN: 0xFFF5A635(Code_Near_Jump)
  FFF5A643  3F6601            rtsd    #4, r6-r6
