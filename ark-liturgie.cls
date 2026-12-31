\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{ark-liturgie}[2026/12/31 v0.64 ARK-Liturgie]

\newif\if@predigt\@predigtfalse
\DeclareOption{predigt}{\@predigttrue}
\DeclareOption{mitpredigt}{\@predigttrue}
\DeclareOption{predigt}{\@predigttrue}

\newif\if@keinebusszeit\@keinebusszeittrue
\DeclareOption{busszeit}{\@keinebusszeitfalse}

\newif\if@ordinarium\@ordinariumfalse
\DeclareOption{ausfuehrlich}{\@ordinariumtrue}
\DeclareOption{ordinarium}{\@ordinariumtrue}
\DeclareOption{handout}{\@ordinariumtrue\@predigttrue}

\newif\if@abendmahl\@abendmahlfalse
\DeclareOption{abendmahl}{\@abendmahltrue}

\newif\if@beichte\@beichtefalse
\DeclareOption{beichte}{\@beichtetrue}

\newif\if@liedertafel\@liedertafelfalse
\DeclareOption{liedertafel}{\@liedertafeltrue}
\DeclareOption{lieder}{\@liedertafeltrue}

\newif\if@auszuglektor\@auszuglektorfalse
\DeclareOption{auszuglektor}{\@auszuglektortrue}
\DeclareOption{auszuglektorin}{\@auszuglektortrue}

\newif\if@verteiler\@verteilerfalse
\DeclareOption{verteiler}{\@verteilertrue}

\newif\if@anmerkungen\@anmerkungenfalse
\DeclareOption{anmerkungen}{\@anmerkungentrue}

\newif\if@begruendung\@begruendungfalse
\DeclareOption{begruendung}{\@begruendungtrue}

\DeclareOption*{
    \PassOptionsToClass{\CurrentOption}{scrartcl}
}

\ProcessOptions\relax

\RequirePackage{etoolbox}
\preto\@classoptionslist{ngerman,notitlepage,bibliography=totoc,parskip=full,fontsize=10pt,a4paper,DIV=18,dvipsnames,onehalfspacing,hidelinks,}
\preto\@raw@classoptionslist{ngerman,notitlepage,bibliography=totoc,parskip=full,fontsize=10pt,a4paper,DIV=18,dvipsnames,onehalfspacing,hidelinks,}

\LoadClass{scrartcl}

% Dokumentvariablen/Befehle
\newcommand*{\autor}[1]{\gdef\@autor{#1}} \newcommand*{\@autor}{}
\newcommand*{\autorAnschrift}[1]{\gdef\@autorAnschrift{#1}} \newcommand*{\@autorAnschrift}{}
\newcommand*{\autorEMail}[1]{\gdef\@autorEMail{#1}} \newcommand*{\@autorEMail}{}
\newcommand*{\autorTelefon}[1]{\gdef\@autorTelefon{#1}} \newcommand*{\@autorTelefon}{}
\newcommand*{\art}[1]{\gdef\@art{#1}} \newcommand*{\@art}{Hauptgottesdienst}
\newcommand*{\titelgrafik}[1]{\gdef\@titelgrafik{#1}} \newcommand*{\@titelgrafik}{}
\newcommand*{\ltitel}[1]{\gdef\@ltitel{#1}} \newcommand*{\@ltitel}{TITEL}
\newcommand*{\feiertag}[1]{\gdef\@feiertag{#1}} \newcommand*{\@feiertag}{}
\newcommand*{\wochenspruch}[1]{\gdef\@wochenspruch{#1}} \newcommand*{\@wochenspruch}{}
\newcommand*{\wochenspruchStelle}[1]{\gdef\@wochenspruchStelle{#1}} \newcommand*{\@wochenspruchStelle}{}
\newcommand*{\ort}[1]{\gdef\@ort{#1}} \newcommand*{\@ort}{}
\newcommand*{\gdatum}[1]{\gdef\@gdatum{#1}} \newcommand*{\@gdatum}{\today}
\newcommand*{\jahr}[1]{\gdef\@jahr{#1}} \newcommand*{\@jahr}{}
\newcommand*{\farbe}[1]{\gdef\@farbe{#1}} \newcommand*{\@farbe}{litgruen}
\newcommand*{\lesejahr}[1]{\gdef\@lesejahr{#1}} \newcommand*{\@lesejahr}{}
\newcommand*{\pfarramt}[1]{\gdef\@pfarramt{#1}} \newcommand*{\@pfarramt}{Pfarramt}
\newcommand*{\musik}[1]{\gdef\@musik{#1}} \newcommand*{\@musik}{}
\newcommand*{\mesnerin}[1]{\gdef\@mesnerin{#1}} \newcommand*{\@mesnerin}{}
\newcommand*{\priest}[1]{\gdef\@priest{#1}} \newcommand*{\@priest}{}
\newcommand*{\diakon}[1]{\gdef\@diakon{#1}} \newcommand*{\@diakon}{}
\newcommand*{\lektorGruss}[1]{\gdef\@lektorGruss{#1}} \newcommand*{\@lektorGruss}{}
\newcommand*{\lektorLesung}[1]{\gdef\@lektorLesung{#1}} \newcommand*{\@lektorLesung}{}
\newcommand*{\prediger}[1]{\gdef\@prediger{#1}} \newcommand*{\@prediger}{}
\newcommand*{\litgesang}[1]{\gdef\@litgesang{#1}} \newcommand*{\@litgesang}{}
\newcommand*{\gesang}[1]{\gdef\@gesang{#1}} \newcommand*{\@gesang}{}
\newcommand*{\abendmahlshelferA}[1]{\gdef\@abendmahlshelferA{#1}} \newcommand*{\@abendmahlshelferA}{}
\newcommand*{\abendmahlshelferB}[1]{\gdef\@abendmahlshelferB{#1}} \newcommand*{\@abendmahlshelferB}{}
\newcommand*{\abendmahlshelferC}[1]{\gdef\@abendmahlshelferC{#1}} \newcommand*{\@abendmahlshelferC}{}
\newcommand*{\fuerb}[1]{\gdef\@fuerb{#1}} \newcommand*{\@fuerb}{}

\newcommand*{\predigttext}[1]{\gdef\@predigttext{#1}} \newcommand*{\@predigttext}{}
\newcommand*{\predigtlied}[1]{\gdef\@predigtlied{#1}} \newcommand*{\@predigtlied}{}
\newcommand*{\anmerkungen}[1]{\gdef\@anmerkungen{#1}} \newcommand*{\@anmerkungen}{}
\newcommand*{\Wochenspruch}{\footnotesize{Wochenspruch aus \@wochenspruchStelle:}\\ \normalsize\textit{\glqq\@wochenspruch\grqq}}
%%%%%%

\def\STOPPFEHLER#1#2{
    \ClassError{#1}{#2}
    \batchmode
    \read-1 to \foo
}

\RequirePackage{babel}

% Frei predigen

\RequirePackage{xcolor}

%\addtokomafont{section}{\color{black}}
%\addtokomafont{subsection}{\color{black}}
%\addtokomafont{subsubsection}{\color{black}}

%% Schnepper-Befehle (frei predigen)
\colorlet{Kopf}{Cerulean!20} % blau
\colorlet{Herz}{Red!20} % rot
\colorlet{Hand}{Green!20} % grün
\colorlet{Wichtig}{Goldenrod} % grün

\newcommand\Kopf{\bgroup\markoverwith{\textcolor{Kopf}{\rule[-.5ex]{2pt}{2.5ex}}}\ULon}
\newcommand\Herz{\bgroup\markoverwith{\textcolor{Herz}{\rule[-.5ex]{2pt}{2.5ex}}}\ULon}
\newcommand\Hand{\bgroup\markoverwith{\textcolor{Hand}{\rule[-.5ex]{2pt}{2.5ex}}}\ULon}
\newcommand\Wichtig{\bgroup\markoverwith{\textcolor{Wichtig}{\rule[-.5ex]{2pt}{2.5ex}}}\ULon}

% / Frei predigen

%\RequirePackage{sectsty}
\RequirePackage{xcolor}
\RequirePackage{soul}
\RequirePackage{verbatim}
\RequirePackage{setspace}
\RequirePackage{rotating}
\RequirePackage{multirow}
\RequirePackage{ragged2e}
%\RequirePackage{parskip}
\RequirePackage{subfiles}
\RequirePackage{microtype}
\RequirePackage{multicol}
%\RequirePackage{gregoriosyms}
\RequirePackage{ifthenx}
\RequirePackage{tocloft}
%\RequirePackage[includefoot, twoside, a4paper%,top=1.27cm,bottom=1.27cm,right=1.27cm,left=2.5cm
%]{geometry}
\RequirePackage[normalem]{ulem} % use normalem to protect \emph
\RequirePackage[none]{hyphenat}
\RequirePackage{tabularray}
\RequirePackage[autostyle=true,german=quotes]{csquotes}
\RequirePackage{needspace}

\usepackage{enumitem}
\setlist[enumerate]{itemsep=1pt, parsep=0pt, topsep=3pt, label=\arabic*.}
\setlist[itemize]{itemsep=1pt, parsep=0pt, topsep=3pt, label=\textbullet}

%% Bibelstellen
\RequirePackage[kurz]{bibleref-german}

%% Layout
%\pagestyle{empty}
\RequirePackage{lettrine}
\renewcommand{\LettrineFontHook}{\color{\@farbe!80}}
\def\xlettrine #1#2 {% note the space before {
  \lettrine{#1}{#2} % a trailing space
}

%% Automatische Verteilerliste
\newcommand\Verteiler[1]{\begin{itemize}#1\end{itemize}}

%% Sprache
\sloppy

%% Farben
\RequirePackage{xcolor,tikz}
\def\Border#1#2#3{%
    \pagecolor{#2}%
    \tikz[remember picture,overlay] {%
        \ifthenelse{\equal{#1}{litweiss}}{
            \draw[line width=#3,#1!30]
            ([shift={(0mm,0mm)}]current page.north west)
            rectangle
            ([shift={(0mm,0mm)}]current page.south east);
        }{
            \draw[line width=#3,#1]
            ([shift={(0mm,0mm)}]current page.north west)
            rectangle
            ([shift={(0mm,0mm)}]current page.south east);
        }
    }
}

\definecolor{litrot}{RGB}{229,53,44}
\definecolor{litviolett}{RGB}{128,0,128}
\definecolor{litweiss}{RGB}{53,47,44}
\definecolor{litgruen}{RGB}{0,128,0}
\definecolor{litschwarz}{RGB}{0,0,0}
\definecolor{litrosa}{RGB}{197,128,140}

%% Seitenfarbe
%\pagecolor{\@farbe!1}

%% Farbiger Streifen

% Sonderzeichen
\newcommand{\+}{{\color{\@farbe!80}\bfseries +}}
\renewcommand\labelitemi{\+}

%% Font-Einstellungen
\addtokomafont{section}{\color{\@farbe!80}}
\addtokomafont{subsection}{\color{\@farbe!80}}
\addtokomafont{subsubsection}{\color{\@farbe!80}}
\RequirePackage{amsfonts}
\RequirePackage{amssymb}
\let\checkmark\undefined

\renewcommand\paragraph{\@startsection{paragraph}{4}{\z@}%
    {3.25ex \@plus 1ex \@minus .2ex}%
    {1.5ex \@plus .23ex}%
    {\itshape\normalsize\color{\@farbe!80}}}
\setcounter{secnumdepth}{1} % Überschriften unter Section keine Nummer
\renewcommand\thesection{\Alph{section}} % Section mit Buchstaben

% Titelseite
\let\do\item
\renewcommand\maketitle{
    \begin{titlepage}
        \thispagestyle{empty}
        {\noindent\bfseries\small{\textit{\textbf{\@autor}}}}\\
        {\small{\textit{\@autorAnschrift}}} \\
        {\small{\textit{\@autorEMail}} --- \small{\textit{\@autorTelefon}}}
        \Border{\@farbe}{white}{0.5cm}
        
        \vfill {\noindent\large\bfseries \@art}
        
        \vfill {\noindent\huge\bfseries\textcolor{\@farbe!80}{\begin{addmargin}[0cm]{4cm}\@ltitel\end{addmargin}}}
        
        \noindent\@feiertag, \@gdatum\ (\@lesejahr)\\ \@ort. \ordinarium{Mit Ordinarium.}

        \ifthenelse{\equal{\@titelgrafik}{}}{}{\vfill\@titelgrafik}

        \begruendung{\vfill Mit Begründungen zu ausgewählten liturgischen Stücken.}
        
        \vfill \noindent\Wochenspruch
        
        \vfill\noindent\hfill \textbf{Stand:} \today
    \end{titlepage}
        
    \newpage
    
    {\noindent\large\bfseries\noindent\color{black}\Large\@art\\\noindent\large\@feiertag\ am \@gdatum, \@ort\par\noindent\large\bfseries\color{\@farbe!80} Liturgische Anweisungen}
    
    \colorlet{Kopf}{white} % blau
    \colorlet{Herz}{white} % rot
    \colorlet{Hand}{white} % grün
    \colorlet{Wichtig}{white} % grün
}

\newcounter{registerzahl}
\setcounter{registerzahl}{0}

\if@abendmahl
    \usepackage[toc]{multitoc}
    \renewcommand*{\multicolumntoc}{2}
\fi

\if@verteiler
\addtocounter{registerzahl}{1}
\fi

\if@liedertafel
\addtocounter{registerzahl}{1}
\fi

\if@auszuglektor
\addtocounter{registerzahl}{1}
\fi

\if@anmerkungen
    \addtocounter{registerzahl}{1}%
\fi

\ifnum\the\value{registerzahl}>2
    \usepackage[toc]{multitoc}
    \renewcommand*{\multicolumntoc}{2}
\fi

\def\Ablauf{\newpage
    {\noindent\bfseries\Large\@art: \@ltitel\\\noindent\large\@feiertag\ am \@gdatum, \@ort\par\noindent\large\bfseries\color{\@farbe!80} Liturgischer Ablauf {\normalsize(\textbf{Stand:} \today)}\vspace{-\baselineskip}}
    \Border{\@farbe}{white}{0.5cm}
    \tableofcontents
    \thispagestyle{empty}
    \enlargethispage{3\baselineskip}

    \if@liedertafel        
        {\noindent\large\bfseries\color{\@farbe!80} Liedertafel}
        \begin{multicols}{3}
            \ifthenelse{\equal{\lieder}{}}{\textit{Keine. Oder?}}{
                \begin{enumerate}
                    \let\do\item
                    \dolistloop\lieder
                \end{enumerate}
            }
        \end{multicols}
    \fi
    
    \if@auszuglektor
        {\noindent\large\bfseries\color{\@farbe!80} Lesungen}
        \begin{multicols}{3}
            \ifthenelse{\equal{\texte}{}}{\textit{Keine. Oder?}}{
                \begin{enumerate}
                    \let\do\item
                    \dolistloop\texte
                \end{enumerate}
            }
        \end{multicols}
    \fi
    
    \if@anmerkungen
        {\noindent\large\bfseries\color{\@farbe!80} Anmerkungen}\par
        %\begin{multicols}{2}
        \noindent\@anmerkungen
        %\end{multicols}
    \fi

    \if@verteiler
        {\noindent\large\bfseries\color{\@farbe!80} Mitwirkende/Verteiler \normalfont\ifthenelse{\equal{\@pfarramt}{}}{}{über \@pfarramt}}
        \begin{multicols}{3}
        \Verteiler{
            \ifthenelse{\equal{\@mesnerin}{}}{}{\item \textit{Mesner:in} \@mesnerin}
            \ifthenelse{\equal{\@lektorGruss}{}}{}{\item \textit{LBegr.} \@lektorGruss}
            \ifthenelse{\equal{\@lektorLesung}{}}{}{\item \textit{Lekt.} \@lektorLesung}
            \ifthenelse{\equal{\@abendmahlshelferA}{}}{}{\item \textit{Abm.} \@abendmahlshelferA}
            \ifthenelse{\equal{\@abendmahlshelferB}{}}{}{\item \textit{Abm.} \@abendmahlshelferB}
            \ifthenelse{\equal{\@abendmahlshelferC}{}}{}{\item \textit{Abm.} \@abendmahlshelferC}
            \ifthenelse{\equal{\@diakon}{}}{}{\item \@diakon}
            \ifthenelse{\equal{\@fuerb}{}}{}{\item \textit{Fürb.} \@fuerb}
            \ifthenelse{\equal{\@musik}{}}{}{\item \textit{Mus.} \@musik}
            \ifthenelse{\equal{\@gesang}{}}{}{\item \textit{Ges.} \@gesang}
            \ifthenelse{\equal{\@litgesang}{}}{}{\item \textit{Lit. Ges.} \@litgesang}
            \ifthenelse{\equal{\@priest}{}}{}{\item \textit{Lit.} \@priest}
            \ifthenelse{\equal{\@prediger}{}}{}{\ifthenelse{\equal{\@prediger}{\@priest}}{}{\item \textit{Pr.} \@prediger}}
        }
        \end{multicols}
    \fi

    \vfill    
    {\noindent\textit{\@autor}\hfill\textit{Tel. \@autorTelefon}\hfill\textit{E-Mail: \@autorEMail}\label{ablauf}}
}

\let\deckblatt\maketitle

%% Inhaltsverzeichnis umbenennen
\newcommand{\cftsectiondotsep}{\cftnodots}
\newcommand{\cftsubsectiondotsep}{\cftnodots}
\newcommand{\cftsubsubsectiondotsep}{\cftnodots}
\cftpagenumbersoff{section}
\cftpagenumbersoff{subsection}
\cftpagenumbersoff{subsubsection}

\expandafter\addto\csname captionsngerman\endcsname{
    \def\contentsname{}
    }

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\def\Kanzelsegen{\Priest{Und der Friede \mbox{Gottes, /} welcher höher ist als alle \mbox{Vernunft, /} bewahre unsere Herzen und Sinne in Christus Jesus.}\hfill\Korr{Amen.}}

% Abschnitte

\def\EROEFFNUNGundANRUFUNG{\filbreak\section{Eröffnung und Anrufung}}
\def\VERKUENDIGUNGundBEKENNTNIS{\filbreak\section{Verkündigung und Bekenntnis}}
\newcommand\HlABENDMAHL[1]{\if@abendmahl\filbreak\section{Heiliges Abendmahl \textit{#1}}\else\STOPPFEHLER{ark-liturgie}{Kein Abendmahl in Dokumentenklasse.}\fi}
\newcommand\HlBEICHTE[1]{\if@beichte\filbreak\section{Beichte \textit{#1}}\else\STOPPFEHLER{ark-liturgie}{Keine Beichte in Dokumentenklasse.}\fi}
\def\SENDUNGundSEGEN{\filbreak\section{Sendung und Segen}}

% Rubriken
\newcommand\rubrik[1]{\par\noindent\textcolor{\@farbe!80}{\upshape #1}\par}
\newcommand\begruendung[1]{\if@begruendung\par\begin{addmargin}[2cm]{2cm}\color{OliveGreen}\footnotesize\itshape\noindent #1\normalfont\normalsize\end{addmargin}\par\fi}
\newcommand\ordinarium[1]{\if@ordinarium#1\fi}
\newcommand\rubriklang[1]{\noindent\begin{Rubrik}#1\end{Rubrik}}

% Anweisungen am Rand
\newcommand\Anweisung[1]{\marginpar{\hspace{-2.5cm}\scriptsize\textbf{#1}}}

% Fehlermeldung im Text
\newcommand\Fehler[1]{\textcolor{\@farbe!80}{\hrule{\Large\centering \textbf{Fehler!} #1\hrule}}}

% Rollen
\newcommand\Gemeinde[1]{\par\textcolor{\@farbe!80}{\textbf{G.}}\ #1}
\newcommand\Korr[1]{\mbox{\textcolor{\@farbe!80}{\textbf{$\divideontimes$}}\ #1}}
\newcommand\Priest[1]{\par\noindent\textcolor{\@farbe!80}{\textbf{P.}}\ #1}
\newcommand\Alle[1]{\par\noindent\textcolor{\@farbe!80}{\textbf{A.}}\ #1}
\let\Liturg\Priest
\newcommand\Prediger[1]{\noindent\textcolor{\@farbe!80}{\textbf{P.}}\ #1}
\newcommand\Kantor[1]{\noindent\textcolor{\@farbe!80}{\textbf{K.}}\ #1}
\newcommand\Diakon[1]{\noindent\textcolor{\@farbe!80}{\textbf{D.}}\ #1}
\newcommand\Lektor[1]{\noindent\textcolor{\@farbe!80}{\textbf{Lk.}}\ #1}
\newcommand\Assist[1]{\noindent\textcolor{\@farbe!80}{\textbf{A.}}\ #1}
\newcommand\Ordner[1]{\noindent\textcolor{\@farbe!80}{\textbf{O.}}\ #1}

% Handlungen
\newcommand\Oremus{\Priest{Lasst uns beten!}}
\newcommand\GemeindeErhebtSich{\hfill\rubrik{Die Gemeinde erhebt sich.}}
\newcommand\stille{\rubrik{Stille.}}
\newcommand\Stille{\stk{Stille}{}}
\newcommand\Geschieht{\rubrik{Geschieht.}}

% Befehle
\newcommand\Sakristeigebet{\stk{Sakristeigebet}{}}
\newcommand\Laeuten{\stk{Läuten}{}}
\newcommand\SakristeigebetLaeuten{\newcommand\LaeutenPraeludium{\stk{Sakristeigebet, Läuten}{}}}
\newcommand\Praeludium{\stk{Präludium}{}}
\newcommand\LaeutenPraeludium{\stk{Läuten, Präludium}{}}
\newcommand\Beginn{\Sakristeigebet\LaeutenPraeludium}
\newcommand\Einzug[1]{\stk{Einzug #1}{}}
\newcommand\Votum{\stk{Trinitarisches Votum}{}
\if@ordinarium
\begin{GebetHelfer}
    Im Namen Gottes / des Vaters / des Sohnes / und des Heiligen Geistes. \Korr{Amen.}
\end{GebetHelfer}
\fi}
\newcommand\Begruessung{\Ansprache{Begrüßung}\begin{displayquote}\Large\Wochenspruch\end{displayquote}}
\newcommand\Salutatio{\stk{Salutatio}{}
\if@ordinarium
\begin{GebetHelfer}
    \Priest{Der Herr sei mit euch.} \Korr{Und mit deinem Geist.}
\end{GebetHelfer}
\fi}
\newcommand\VotumSalutatio{\stk{Votum, Salutatio}{}
\if@ordinarium
\begin{GebetHelfer}
    Im Namen Gottes / des Vaters / des Sohnes / und des Heiligen Geistes. \Korr{Amen.}
\end{GebetHelfer}

\begin{GebetHelfer}
    \Priest{Der Herr sei mit euch.} \Korr{Und mit deinem Geist.}
\end{GebetHelfer}
\fi}
\let\Gruss\Salutatio

\newcommand\Eingangslied[1]{\Lied{Eingangslied}{EL}{#1}}
\newcommand\entfaltetesKyrie[1]{\Lied{Entfaltetes Kyriegebet mit #1}{EKy}{#1}}
\newcommand\Kyrie[1]{\Lied{Kyrie}{Ky}{#1}}
\newcommand\Halleluja[1]{
    \if@keinebusszeit
        \Lied{Halleluja}{Hall}{#1}
        \renewcommand\Halleluja[1]{
            \stk{Halleluja}{#1}
        }
    \else
        \STOPPFEHLER{ark-liturgie}{Kein Halleluja in Bußzeiten.}
    \fi
}
\newcommand\HallelujaVers[1]{
    \if@keinebusszeit
        \Lied{Hallelujavers}{HallV}{#1}
    \else
        \STOPPFEHLER{ark-liturgie}{Kein Halleluja in Bußzeiten.}
    \fi
}
\newcommand\Gloria[1]{\if@keinebusszeit\Lied{Gloria}{Glo}{#1}\else\STOPPFEHLER{ark-liturgie}{Kein Gloria in Bußzeiten.}\fi}
\newcommand\Glorialied[1]{\if@keinebusszeit\Lied{Glorialied}{GloL}{#1}\else\STOPPFEHLER{ark-liturgie}{Kein Gloria in Bußzeiten.}\fi}
\newcommand\Beichtlied[1]{\if@beichte\Lied{Beichtlied}{BL}{#1}\fi}
\newcommand\Beichthandlung{\stk{Beichthandlung}{}}
\newcommand\AbendmahlLied[1]{\if@abendmahl\Lied{Lied zum Abendmahl}{Abm}{#1}\else\STOPPFEHLER{ark-liturgie}{Kein Abendmahl in Dokumentenklasse.}\fi}
\newcommand\Liedvers[1]{\Lied{Liedvers}{LV}{#1}}
\newcommand\Wochenlied[1]{\Lied{Wochenlied}{WL}{#1}}
\newcommand\Hauptlied[1]{\Lied{Hauptlied}{HL}{#1}}
\newcommand\Predigtlied[1]{\Lied{Predigtlied}{PL}{#1}}
\newcommand\Schlusslied[1]{\Lied{Schlusslied}{SL}{#1}}
\newcommand\GloriaInExcelsis[1]{\Lied{Gloria in Excelsis}{GiE}{#1}}

\newcommand\Beichtgebet[1]{\if@beichte\Lied{Beichtgebet/Sündenbekenntnis}{SB}{#1}\fi}
\let\Suendenbekenntnis\Beichtgebet
\newcommand\Stiftungsworte{\if@beichte\stk{Stiftungsworte zur Beichte}{}\fi}
\newcommand\Besinnung{\if@beichte\stk{Besinnung}{}\fi}
\newcommand\Beichtfragen{\if@beichte\stk{Beichtfragen}{}\fi}
\newcommand\Absolution{\if@beichte\stk{Absolution}{}\fi}

\newcommand\Abkuendigungen{\stk{Abkündigungen}{}}

\newcommand\SendungBenedicamus{\stk{Salutatio, Sendung, Benedicamus}{}
\if@ordinarium
\begin{GebetHelfer}
    \Priest{Der Herr sei mit euch.} \Korr{Und mit deinem Geist.}

    \Priest{Gehet im Frieden des Herrn.} \Korr{Gott sei ewiglich Dank.}
\end{GebetHelfer}
\fi}
\newcommand\Postludium{\stk{Postludium}{}}
\newcommand\StillesEnde{\stk{Stiller Auszug}{}}
\newcommand\Auszug{\stk{Auszug}{}}

\newcommand\Confiteor{\stk{Confiteor}{}
\if@ordinarium
\begin{GebetHelfer}
    \Priest{Unsere Hilfe steht im Namen des Herrn.}\\
    \Korr{Der Himmel und Erde gemacht hat.}

    \Priest{Wir sind hier versammelt, / um miteinander Gottes Wort zu hören\if@abendmahl, /\else\ / und\fi\ ihn im Gebet und Loblied anzurufen\if@abendmahl\ / und das Mahl des Herrn miteinander zu feiern\fi.
    
    Vor Gott erkennen wir, / daß wir gesündigt haben / in Gedanken, / Worten / und in dem, / was wir getan / oder unterlassen haben. Aus eigener Kraft können wir nicht frei werden. Darum sehen wir auf Christus / und beten: / Gott sei mir Sünder gnädig.}
    
    \Alle{Der allmächtige Gott erbarme sich unser, / er vergebe uns unsere Sünde / und führe uns zum ewigen Leben. / Amen.}
    
    \Priest{Der barmherzige Gott hat sich unser erbarmt. Jesus Christus ist für uns gestorben. Durch ihn vergibt uns Gott / und macht uns zu seinen Kindern. Wer glaubt und getauft ist, / der wird selig werden. Das gebe Gott uns allen.}
    
    \Korr{Amen.}
\end{GebetHelfer}
\fi}
\newcommand\Beichte{\if@beichte\filbreak\stk{Beichte (statt Confiteor)}{}\else\STOPPFEHLER{ark-liturgie}{Keine Beichte in Dokumentenklasse.}\fi}
\newcommand\Schuldbekenntnis{\stk{Schuldbekenntnis}{}}
\newcommand\Gnadenzusage{\stk{Gnadenzusage}{}}
\newcommand\SConfiteor{\stk{Salutatio, Confiteor}{}
\if@ordinarium
\begin{GebetHelfer}
    \Priest{Der Herr sei mit euch.} \Korr{Und mit deinem Geist.}
    
    \Priest{Unsere Hilfe steht im Namen des Herrn.}\\
    \Korr{Der Himmel und Erde gemacht hat.}

    \Priest{Wir sind hier versammelt, / um miteinander Gottes Wort zu hören\if@abendmahl, /\else\ / und\fi\ ihn im Gebet und Loblied anzurufen\if@abendmahl\ / und das Mahl des Herrn miteinander zu feiern\fi.
    
    Vor Gott erkennen wir, / daß wir gesündigt haben / in Gedanken, / Worten / und in dem, / was wir getan / oder unterlassen haben. Aus eigener Kraft können wir nicht frei werden. Darum sehen wir auf Christus / und beten: / Gott sei mir Sünder gnädig.}
    
    \Alle{Der allmächtige Gott erbarme sich unser, / er vergebe uns unsere Sünde / und führe uns zum ewigen Leben. / Amen.}
    
    \Priest{Der barmherzige Gott hat sich unser erbarmt. Jesus Christus ist für uns gestorben. Durch ihn vergibt uns Gott / und macht uns zu seinen Kindern. Wer glaubt und getauft ist, / der wird selig werden. Das gebe Gott uns allen.}
    
    \Korr{Amen.}
\end{GebetHelfer}
\fi}
\newcommand\SSchuldbekenntnis{\stk{Salutatio, Schuldbekenntnis}{}
\if@ordinarium
\begin{GebetHelfer}
    \Priest{Der Herr sei mit euch.} \Korr{Und mit deinem Geist.}
    
    \Priest{Unsere Hilfe steht im Namen des Herrn.}\\
    \Korr{Der Himmel und Erde gemacht hat.}
\end{GebetHelfer}
\fi}
\newcommand\AKG[1]{\stk{Fürbitten}{#1}
\if@ordinarium
\begin{GebetHelfer}
    \Oremus\ \stille
\end{GebetHelfer}
\fi}
\newcommand\AKGmitLied[2]{\stk{Fürbitten}{(#1) mit #2}\zulieder{\textit{Füb.} #2}
\if@ordinarium
\begin{GebetHelfer}
    \Oremus\ \stille
\end{GebetHelfer}
\fi}

\newcommand\Schlussversikel{\stkNull{Schlußversikel}{}
\if@ordinarium
\begin{GebetHelfer}
    \Priest{Danket dem Herrn, / denn er ist freundlich. \Opt{Hallelujah.}}\\
    \Korr{Und seine Güte währet ewiglich. \Opt{Hallelujah.}}
\end{GebetHelfer}
\fi}
\newcommand\Dankgebet[1]{\stk{Dankgebet (#1)}{}
\if@ordinarium
\begin{GebetHelfer}
    \Oremus\ \stille
\end{GebetHelfer}
\fi}

\newcommand\DankgebetFB[1]{\stk{Dankgebet mit Fürbitten (#1)}{}
\if@ordinarium
\begin{GebetHelfer}
    \Oremus\ \stille
\end{GebetHelfer}
\fi}

\newcommand\Introitus[1]{\Lied{Introitus}{Int}{#1}}
\newcommand\Psalm[1]{\Lied{Psalmgebet}{Ps}{#1}}
\newcommand\Epistel[1]{\Text{Epistel}{Ep}{#1}}
\newcommand\AltesTestament[1]{\Text{Altes Testament}{AT}{#1}}
\newcommand\Evangelium[1]{\Text{Evangelium}{Ev}{#1}}

\newcommand\Credo[1]{\if@ordinarium\begin{Gebetu}{Credo #1}
\ifthenelse{\equal{#1}{Apostolicum}}{%
\enlargethispage{2em} Ich glaube an Gott, den Vater, / den Allmächtigen, / den Schöpfer des Himmels und der Erde.\par 
Und an Jesus Christus, / seinen eingeborenen Sohn, unsern Herrn, / empfangen durch den Heiligen Geist, / geboren von der Jungfrau Maria, / gelitten unter Pontius Pilatus, / gekreuzigt, gestorben und begraben, / hinabgestiegen in das Reich des Todes, / am dritten Tage auferstanden von den Toten, / aufgefahren in den Himmel; / er sitzt zur Rechten Gottes, / des allmächtigen Vaters; / von dort wird er kommen, / zu richten die Lebenden und die Toten.\par
Ich glaube an den Heiligen Geist, / die heilige christliche Kirche, / Gemeinschaft der Heiligen, / Vergebung der Sünden, / Auferstehung der Toten und das ewige Leben. Amen.%
}{%
\enlargethispage{4em}Wir glauben an den einen Gott, / den Vater, / den Allmächtigen, / der alles geschaffen hat, / Himmel und Erde, / die sichtbare und die unsichtbare Welt.\par
Und an den einen Herrn Jesus Christus, / Gottes eingeborenen Sohn, / aus dem Vater geboren vor aller Zeit: / Gott von Gott, / Licht vom Licht, / wahrer Gott vom wahren Gott, / gezeugt, nicht geschaffen, / eines Wesens mit dem Vater; / durch ihn ist alles geschaffen. Für uns Menschen und zu unserm Heil ist er vom Himmel gekommen, / hat Fleisch angenommen durch den Heiligen Geist / von der Jungfrau Maria und ist Mensch geworden. Er wurde für uns gekreuzigt unter Pontius Pilatus, / hat gelitten und ist begraben worden, / ist am dritten Tage auferstanden nach der Schrift / und aufgefahren in den Himmel. Er sitzt zur Rechten des Vaters  / und wird wiederkommen in Herrlichkeit, / zu richten die Lebenden und die Toten; / seiner Herrschaft wird kein Ende sein.\par
Wir glauben an den Heiligen Geist, / der Herr ist und lebendig macht, / der aus dem Vater und dem Sohn hervorgeht, / der mit dem Vater und dem Sohn angebetet und verherrlicht wird, / der gesprochen hat durch die Propheten, / und die eine, heilige, christliche und apostolische Kirche. Wir bekennen die eine Taufe zur Vergebung der Sünden. Wir erwarten die Auferstehung der Toten / und das Leben der kommenden Welt. Amen.%
}
\end{Gebetu}
\else
\stk{Credo #1}{}
\fi}

\newcommand\CredoGesungen[1]{\stk{Credo #1 (gesungen)}{}
\zulieder{\textit{Cred.} #1}
\fi}

\newcommand\Schlussevangelium[1]{\Text{Schlussevangelium}{SEv}{#1}}

\newcommand\Totenglocke{\stk{Läuten der Totenglocke}{}}

\newcommand\gabenbereitung{\stkNull{Gabenbereitung/Offertorium}{}
\if@ordinarium
\rubrik{Allein.}
\begin{GebetHelfer}
    \Priest{Gepriesen bist du, / Herr, / unser Gott, / Schöpfer der Welt. Du schenkst das Brot, / die Frucht der Erde und der menschlichen Arbeit. Wir bringen dieses Brot vor dein Angesicht, / damit es uns das Brot des Lebens werde.}

    \Priest{Gepriesen bist du, / Herr, / unser Gott, / Schöpfer der Welt. Du schenkst uns den Wein, / die Frucht des Weinstocks und der menschlichen Arbeit. Wir bringen diesen Kelch vor dein Angesicht, / damit er uns der Kelch des Heiles werde.}
\end{GebetHelfer}
\fi}

\newcommand\praefation{\stkNull{Präfationsdialog und Präfation}{}
\if@ordinarium
\begin{GebetHelfer}
    \Priest{Der Herr sei mit euch.} \Korr{Und mit deinem Geist.}

    \Priest{Erhebet eure Herzen.} \Korr{Wir erheben sie zum Herren.}

    \Priest{Lasset uns danksagen / dem Herrn / unserem Gott.} \Korr{Das ist würdig und recht.}

    \Priest{Wahrahft würdig ist es und recht, \dots}
\end{GebetHelfer}
\fi}
\newcommand\epiklese{\stkNull{Epiklese}{}
\if@ordinarium
\begin{GebetHelfer}
    \Priest{Gelobet seist du, / Herr des Himmels und der Erde, / dass du dich über deine Geschöpfe erbarmt / und deinen eingebornen Sohn in unser Fleisch gesandt hast. / Wir danken dir für die Erlösung, / die du uns bereitet hast / durch das heilige, allgenugsame Opfer seines Leibes und Blutes / am Stamme des Kreuzes. In seinem Namen und zu seinem Gedächtnis versammelt, / bitten wir dich, Herr:\par Sende herab auf uns den Heiligen Geist, / heilige und erneuere uns nach Leib und Seele / und gib, / dass wir unter diesem \+\ Brot und \+\ Wein / deines Sohnes wahren Leib und Blut / im rechten Glauben / zu unserm Heil empfangen, / da wir jetzt nach seinem Befehl / sein eigen Testament / also handeln und brauchen.}
\end{GebetHelfer}
\fi}
\newcommand\anamnese{\stkNull{Anamnese}{}
\if@ordinarium
\begin{GebetHelfer}
    \Priest{So gedenken wir, / Herr, / himmlischer Vater, / des heilbringenden Leidens und Sterbens / deines lieben Sohnes Jesus Christus. Wir preisen seine sieghafte Auferstehung von den Toten / und getrösten uns seiner Auffahrt in dein himmlisches Heiligtum, / wo er, / unser Hoherpriester, / uns immerdar vor dir vertritt. Und wie wir alle / durch die Gemeinschaft seines Leibes und Blutes / ein Leib sind in Christus, / so bringe zusammen deine Gemeinde / von den Enden der Erde, / und lass uns / mit allen Gläubigen / das Hochzeitsmahl des Lammes feiern / in seinem Reich. Durch ihn sei dir, / allmächtiger Gott, / im Heiligen Geiste / Lob und Ehre, / Preis und Anbetung / jetzt und immerdar / und von Ewigkeit zu Ewigkeit.}\\
    \Korr{Amen.}
\end{GebetHelfer}
\fi}

\newcommand\Vaterunser[1]{\ifstrempty{#1}{}{\zulieder{\textit{\color{\@farbe!80} VU.} #1}}\if@ordinarium\begin{Gebetu}{Vaterunser\ifstrempty{#1}{}{: #1}}
    Vater unser im Himmel. Geheiligt werde dein Name. Dein Reich komme. Dein Wille geschehe, / wie im Himmel, so auf Erden. Unser tägliches Brot gib uns heute. Und vergib uns unsere Schuld, / wie auch wir vergeben unsern Schuldigern. Und führe uns nicht in Versuchung, / sondern erlöse uns von dem Bösen. Denn dein ist das Reich und die Kraft und die Herrlichkeit / in Ewigkeit. Amen.
\end{Gebetu}
\else
    \stk{Vaterunser\ifstrempty{#1}{}{: #1}}{}
\fi
}
\let\VaterunserAbm\Vaterunser

\newcommand\VerbaTestamenti{\stkNull{Einsetzungsworte}{}
\if@ordinarium
\begin{GebetHelfer}
    \Priest{Unser Herr Jesus Christus, / in der Nacht, da verraten ward, / nahm er das Brot, / dankte und brach's / und gab's seinen Jüngern und sprach: \textsc{Nehmet hin und esst, / \+\ das ist mein Leib, / der für euch gegeben wird. Solches tut / zu meinem Gedächtnis.}}

    \rubrik{Elevation.}

    \Priest{Desselbigengleichen nahm er auch den Kelch / nach dem Abendmahl, / und dankte / und gab ihnen den und sprach: \textsc{Nehmet hin und trinket alle daraus, / dieser Kelch ist das neue Testament \+\ in meinem Blut, / das für euch vergossen wird / zur Vergebung der Sünden. Solches tut, / so oft ihr's trinket, / zu meinem Gedächtnis.}}

    \rubrik{Elevation.}
\end{GebetHelfer}
\fi}
\newcommand\HauptmannvonKapernaum{\stkNull{Hauptmann von Kapernaum}{}
\if@ordinarium
\begin{GebetHelfer}
    Herr, / ich bin nicht wert, / dass du eingehst unter mein Dach. Aber sprich nur ein Wort, / so wird meine Seele gesund.
\end{GebetHelfer}
\fi}
\newcommand\abendmahlLied[1]{\if@abendmahl\Lied{Lied zum Abendmahl}{Abm}{#1}\else\STOPPFEHLER{ark-liturgie}{Kein Abendmahl in Dokumentenklasse.}\fi}
\newcommand\Sanctus{\stkNull{Sanctus}{}
\if@ordinarium
\begin{GebetHelfer}
    Heilig, heilig, heilig / ist der Herre Zebaoth, / alle Lande sind seiner Ehre voll. Hosianna in der Höhe! Gebenedeit sei, der da kommt / im Namen des Herrn. Hosianna in der Höhe!
\end{GebetHelfer}
\fi}
\newcommand\Akklamation{\stkNull{Geheimnis des Glaubens}{}
\if@ordinarium
\begin{GebetHelfer}
    Deinen Tod, o Herr, verkünden wir, / und deine Auferstehung preisen wir, / bis du kommst in Herrlichkeit.
\end{GebetHelfer}
\fi}
\let\GeheimnisDesGlaubens\Akklamation
\newcommand\Friedensgruss{\stkNull{Friedensgruß}{}
\if@ordinarium
\begin{GebetHelfer}
    \Priest{Der Friede des Herren / sei mit euch allen.} \Korr{Amen.}

    \Priest{Und nun gebt einander ein Zeichen des Friedens mit den Worten: \textit{Friede sei mit dir.}}
\end{GebetHelfer}
\fi}
\newcommand\AgnusDei{\stkNull{Agnus Dei}{}
\if@ordinarium
\begin{GebetHelfer}
    Christe, du Lamm Gottes, / der du trägst die Sünd der Welt, / erbarm dich unser.
    
    Christe, du Lamm Gottes, / der du trägst die Sünd der Welt, / erbarm dich unser.
    
    Christe, du Lamm Gottes, / der du trägst die Sünd der Welt, / gib uns deinen Frieden.
    
    Amen.
\end{GebetHelfer}
\fi}
\newcommand\Kommunion[1]{
    \ifstrempty{#1}{
        \stkNull{Kommunion}{}
    }{
        \stkNull{Kommunion, dazu #1}{}
        \zulieder{\textit{\color{\@farbe!80} Komm.} #1}
    }
    \if@ordinarium
    \begin{GebetHelfer}
        \Priest{Christi Leib / für dich gegeben.}\\
        \Korr{Amen.}

        \Priest{Christi Blut / für dich vergossen.}\\
        \Korr{Amen.}
    \end{GebetHelfer}
    \fi
}
\newcommand\Einladung{\stkNull{Einladung}{}
\if@ordinarium
\begin{GebetHelfer}
    \Priest{Und nun kommt herzu, / denn es ist alles bereit. Sehet und schmecket, / wie freundlich der Herr ist. Wohl dem, / der auf ihn trauet.}
\end{GebetHelfer}
\fi}
\newcommand\Segen[1]{\stk{#1 Segen}{}%
\if@ordinarium
\begin{GebetHelfer}
\Priest{\ifthenelse{\equal{#1}{Trinitarischer}}{%
Es segne euch der allmächtige Gott, / \+\ der Vater / und der Sohn / und der Heilige Geist.
}{%
Der Herr segne euch / und behüte euch. Der Herr lasse sein Angesicht leuchten über euch / und sei euch gnädig. Der Herr erhebe sein Angesicht auf euch / und gebe euch \+\ Frieden.
}} \Korr{Amen.}
\end{GebetHelfer}
\fi}
\newcommand\Kollekte[1]{\stk{Kollektengebet}{#1}
\if@ordinarium
\begin{GebetHelfer}
    \Oremus\ \stille
\end{GebetHelfer}
\fi}
\newcommand\Tagesgebet{\stk{Tagesgebet}{}
\if@ordinarium
\begin{GebetHelfer}
    \Oremus\ \stille
\end{GebetHelfer}
\fi}
\newcommand\Eingangsgebet{\stk{Eingangsgebet}{}
\if@ordinarium
\begin{GebetHelfer}
    \Oremus\ \stille
\end{GebetHelfer}
\fi}

% stk
\newcommand\stkNull[2]{%
    \filbreak
    \subsection*{#1\ifthenelse{\equal{#2}{}}{}{:}\ #2\hfill\hyperref[ablauf]{\normalfont\footnotesize\itshape [Ablauf]}}
    \nopagebreak[4]
}
\newcommand\stk[2]{ %
    \stkNull{#1}{#2}%
    \ifthenelse{\equal{#2}{}}{\addcontentsline{toc}{subsection}{#1\ #2}}{\addcontentsline{toc}{subsection}{#1:\ #2}}
    \nopagebreak[4]
}

% Lied
\newcommand\Lied[3]{ %
    \ifthenelse{\equal{#3}{}}{%
        \stk{#1}{}
    }{%
        \stk{#1}{#3}
        \ifthenelse{\equal{#2}{}}{%
            \zulieder{#3}
        }{
            \zulieder{\textit{\color{\@farbe!80} #2.}\ #3}
        }
    }   
}
\newcommand\GBLied[1]{\Lied{Lied:}{}{#1}}
%% Liste
\def\lieder{}
\def\zulieder#1{%
    \global\listadd{\lieder}{#1}
}

% Text
\newcommand\Text[3]{%
    \stk{#1}{#3}
    \ifthenelse{\equal{#2}{}}{%
        \zutexte{#3}
    }{%
        \zutexte{\textit{\color{\@farbe!80} #2.}\ #3}
    }
}
\newcommand\Lesung[1]{\Text{Lesung}{}{#1}}
% Liste
\def\texte{}
\def\zutexte#1{%
    \global\listadd{\texte}{#1}
}

\newcommand\Ansprache[1]{\stk{Ansprache}{#1}}
\newcommand\Handlung[1]{\stk{#1}{}}
\newcommand\Gebet[1]{\stk{Gebet:}{#1}}
\newcommand\Gesang[1]{\stk{Gesang:}{#1}}
\newcommand\Hymnus[1]{\stk{Hymnus:}{#1}}

\newcommand\Predigt[1]{
    \if@predigt\subfile{#1}\newpage\else\ifthenelse{\equal{\@predigtlied}{}}{}{\Predigtlied{\@predigtlied}}\fi
}

\let\PredigtInline\relax

%\ifthenelse{\equal{ARGUMENT1}{VERGLEICH}}{WAHR}{FALSCH}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Befehle
\newcommand\Opt[1]{%
    \textcolor{\@farbe!80}{{[}}%
    \,#1\,%
    \textcolor{\@farbe!80}{{]}}
}

\newcommand\opt[2]{\textcolor{\@farbe!80}{{[}}\,#1\,\textcolor{\@farbe!80}{{|}}\,#2\,\textcolor{\@farbe!80}{{]}}}

\newcommand\oPt[2]{
    \begin{tblr}{
      cells = {l},
      vlines = {\@farbe!80},
    }
      #1 & #2 \\
    \end{tblr}
}

\newcommand\OPT[2]{
    \filbreak
    \rubrik{#1}
    \begin{tblr}{colspec={|[2pt,\@farbe!80]l}}
      #2 \\
    \end{tblr}
}

\newcommand\opT[3]{\textcolor{\@farbe!80}{{[}}\,#1\,\textcolor{\@farbe!80}{{|}}\,#2\,\textcolor{\@farbe!80}{{|}}\,#3\,\textcolor{\@farbe!80}{{]}}}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Umgebungen

\RequirePackage{comment}
\RequirePackage{etoolbox}
\if@predigt
    \newenvironment{predigt}{ % vorher
        \newpage
        %\KOMAoptions{paper=A5}
        \KOMAoptions{fontsize=14pt}
        %\recalctypearea
        \noindent\textit{\@autor}\par\part*{\textcolor{\@farbe!80}\@ltitel}
        \addcontentsline{toc}{subsection}{Predigt über \@predigttext}
        \par\textit{Predigt über \@predigttext\ (\@lesejahr)\\\@gdatum, \@feiertag}\vspace{0.75em}\hrule\hrule\vspace{1.75em}
        %\newpage
        \large
        \Priest{Gnade sei mit \mbox{euch /} und Friede von Gott, unserm \mbox{Vater, /} und dem Herrn Jesus Christus.}\hfill \Korr{Amen.} % Kanzelgruß
        \par
        \rubrik{\Opt{Gebet vor der Predigt}}
        \par
        \vspace{0.5cm}
        \setstretch{1.5}
    }{ % danach
        \setstretch{1}
        \vspace{0.5cm}
        \par\Kanzelsegen % Kanzelsegen
        \par
        \rubrik{\Opt{Gebet nach der Predigt}}
        \par
        %\begin{center}Amen.\end{center}
        %\KOMAoptions{paper=A4}
        \normalsize
        \ifthenelse{\equal{\@predigtlied}{}}{}{\Predigtlied{\@predigtlied}}
        \KOMAoptions{fontsize=10pt}
        %\normalsize
        \cleardoublepage
        %\recalctypearea
        \par
    }
\else
    \excludecomment{predigt}
    \AtEndEnvironment{predigt}{
        \stk{Predigt über: \@predigttext}{}
        \ifthenelse{\equal{\@predigtlied}{}}{}{
            \Predigtlied{\@predigtlied}
        }
    }
\fi

\newenvironment{rubriku}{ % vorher
    \vspace{0.2cm}
    \begin{center}
    \footnotesize
    \color{\@farbe!80}
}{ % danach
    \end{center}
}

\newenvironment{begruendungu}{ % vorher
    \if@begruendung
    \vspace{0.2cm}
    \footnotesize
    \itshape
    \color{OliveGreen}
    \begin{addmargin}[2cm]{2cm}
}{ % danach
    \end{addmargin}
    \fi
}

\newenvironment{predigttextu}{ % vorher
    \Needspace{10\baselineskip}
    \subsubsection*{Lesung des Predigttextes: \@predigttext}
    \setlength{\columnsep}{0.05\textwidth}
    \begin{multicols}{2}
    %\begin{displayquote}
    %\LARGE
}{ % danach
    \par\null\hfill \mbox{\normalsize \@predigttext}
    %\end{displayquote}
    \end{multicols}
}

\newenvironment{Kollekteu}{ % vorher
    \Needspace{7\baselineskip}
    \nopagebreak[4]\Kollekte
    \begin{GebetHelfer}
}{ % danach
    \end{GebetHelfer}
}

\newenvironment{Begruessungu}{ % vorher
    \Needspace{7\baselineskip}
    \Begruessung
    \LARGE
}{ % danach
    \par
}

\newenvironment{GebetHelfer}{ % vorher
    \nopagebreak[4]
    \LARGE
}{ % danach
    \par
    \filbreak
}

\newenvironment{AKGu}[2][]{ % vorher
    \nopagebreak[4]\AKG{#2}
    \begin{multicols}{2}
    \begin{GebetHelfer}
}{ % danach
    \end{GebetHelfer}
    \end{multicols}
    \par
}

\newenvironment{Dankgebetu}[1]{ % vorher
    \nopagebreak[4]\Dankgebet{#1}
    \begin{GebetHelfer}
}{ % danach
    \end{GebetHelfer}
}

\newenvironment{DankgebetFBu}[1]{ % vorher
    \nopagebreak[4]\DankgebetFB{#1}
    \begin{GebetHelfer}
}{ % danach
    \end{GebetHelfer}
}

\newenvironment{Gebetu}[1]{ % vorher
    \nopagebreak[4]\stk{#1}{}
    \begin{GebetHelfer}
}{ % danach
    \end{GebetHelfer}
}

\newenvironment{GebetPu}[1]{ % vorher
    \nopagebreak[4]\paragraph{#1}
    \begin{GebetHelfer}
}{ % danach
    \end{GebetHelfer}
}

\newenvironment{AKGmitLiedu}{ % vorher
    \Needspace{7\baselineskip}
    \nopagebreak[4]\AKGmitLied
    \begin{GebetHelfer}
}
{ % danach
    \end{GebetHelfer}
}

\newenvironment{EpistelU}[1]{ % vorher
    \newpage
    \def\EpistelU@ref{#1}
    \Needspace{7\baselineskip}
    \Epistel{#1}
    %
    \setlength{\columnsep}{0.05\textwidth}
    \begin{multicols}{2}
    %\begin{displayquote}
    \LARGE
}{ % danach
    %\hfill {\normalsize \@predigttext}
    %\end{displayquote}
    \par\null\hfill \mbox{\normalsize \EpistelU@ref}
    \end{multicols}
    %\Needspace{7\baselineskip}
    \par\newpage
}

\newenvironment{ATU}[1]{ % vorher
    \newpage
    \def\ATU@ref{#1}
    \Needspace{7\baselineskip}
    \AltesTestament{#1}
    %
    \setlength{\columnsep}{0.05\textwidth}
    \begin{multicols}{2}
    %\begin{displayquote}
    \LARGE
}{ % danach
    %\hfill {\normalsize \@predigttext}
    %\end{displayquote}
    \par\null\hfill \mbox{\normalsize \ATU@ref}
    \end{multicols}
    \par\newpage
}

\newenvironment{EvangeliumU}[1]{ % vorher
    \newpage
    \def\EvangeliumU@ref{#1}
    \Needspace{7\baselineskip}
    \Evangelium{#1}
    %
    \setlength{\columnsep}{0.05\textwidth}
    \begin{multicols}{2}
    %\begin{displayquote}
    \LARGE
}{ % danach
    %\hfill {\normalsize \@predigttext}
    %\end{displayquote}
    \par\null\hfill \mbox{\normalsize \EvangeliumU@ref}
    \end{multicols}
    \par\newpage
}

\newenvironment{LesungU}[1]{ % vorher
    \newpage
    \def\LesungU@ref{#1}
    \Needspace{7\baselineskip}
    \Lesung{#1}
    %
    \setlength{\columnsep}{0.05\textwidth}
    \begin{multicols}{2}
    %\begin{displayquote}
    \LARGE
}{ % danach
    %\hfill {\normalsize \@predigttext}
    %\end{displayquote}
    \par\null\hfill \mbox{\normalsize \LesungU@ref}
    \end{multicols}
    \par\newpage
}

\newenvironment{predigtschlussgebet}{ % vorher
    \Needspace{5\baselineskip}
    \subsubsection*{Predigtschlußgebet}
    \LARGE
    \Priest{}
}{ % danach
    \Korr{Amen.}
    \par
}

\setcounter{tocdepth}{2}

\RequirePackage{hyperref}

\endinput % Das ist das Ende von liturgie.cls